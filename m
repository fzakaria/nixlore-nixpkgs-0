From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwdsphinx: init at 2.0.3
Date: Thu, 28 Aug 2025 18:16:05 +0000
Message-ID: <437378.rc2308195445@nixpkgs.nixlore.dev>
In-Reply-To: <437378.rc2306892463@nixpkgs.nixlore.dev>
References: <437378@nixpkgs.nixlore.dev> <437378.rc2306892463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437378#discussion_r2308195445
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "pwdsphinx";

`$out/share/doc` probably, kinda like what BSPWM does with its example `bspwmrc` and `sxhkdrc` files (`$out/share/doc/bspwm/examples`)
