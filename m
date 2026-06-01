From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.cudnn-frontend: 1.16.0 -> 1.24.0
Date: Mon, 01 Jun 2026 11:52:33 +0000
Message-ID: <526689.rc3333886146@nixpkgs.nixlore.dev>
In-Reply-To: <526689@nixpkgs.nixlore.dev>
References: <526689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526689#discussion_r3333886146
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cudnn-frontend/build-system.patch b/pkgs/development/python-modules/nvidia-cudnn-frontend/build-system.patch
> @@ -0,0 +1,9 @@
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -1,5 +1,5 @@
> + [build-system]
> +-requires = ["setuptools>=64", "cmake>=3.18", "ninja==1.11.1.1", "pybind11[global]>=2.13,<3"]
> ++requires = ["setuptools>=64", "cmake>=3.18", "ninja", "pybind11"]

I'd rather use `substituteInPlace` for such a trivial patch.
