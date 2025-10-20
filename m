From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 21:03:50 +0000
Message-ID: <453976.rc2446121082@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.fcd67e5c028f@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.fcd67e5c028f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446121082
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ffmpeg/default.nix b/pkgs/development/python-modules/python-ffmpeg/default.nix
> @@ -1,24 +1,42 @@
> [...]
> -  setuptools-scm,
> +  pytestCheckHook,
> +  pytest-asyncio,
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "python_ffmpeg";
> +  pname = "python-ffmpeg";

Should this be aliased?
