From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.pykrige:_1.7.2_=E2=86=92_1.7.3?=
Date: Mon, 17 Nov 2025 08:24:04 +0000
Message-ID: <462338.rc2533125873@nixpkgs.nixlore.dev>
In-Reply-To: <462338.patch.725f0f39c650@nixpkgs.nixlore.dev>
References: <462338@nixpkgs.nixlore.dev> <462338.patch.725f0f39c650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462338#discussion_r2533125873
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pentapy/default.nix b/pkgs/development/python-modules/pentapy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "pentapy";
> +    tag = "v${version}";
> +    hash = "sha256-lw512rZCrwumDunoWFfd0HxCv0HAn/bAmIz8l8VeBP8=";
> +  };
> +
> +  build-system = [
> +    cython
> +    numpy

I am not sure if `numpy` is needed as build-system dependency.
