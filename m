From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.svgdigitizer: 0.13.0 -> 0.14.1
Date: Thu, 20 Nov 2025 06:14:32 +0000
Message-ID: <463352.rc2544485254@nixpkgs.nixlore.dev>
In-Reply-To: <463352.patch.87911efdc4ae@nixpkgs.nixlore.dev>
References: <463352@nixpkgs.nixlore.dev> <463352.patch.87911efdc4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463352#discussion_r2544485254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
> @@ -29,20 +29,24 @@
> [...]
>    };
>  
>    build-system = [
>      setuptools
>    ];
>  
> +  pythonRelaxDeps = [
> +    "pymupdf"

Let's give upstream a day or two to reply:

- https://github.com/echemdb/svgdigitizer/issues/274
