From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcd-font: 2017-08-24 -> 2026.2
Date: Mon, 14 Sep 2026 23:24:27 +0000
Message-ID: <563296.rc4010470709@nixpkgs.nixlore.dev>
In-Reply-To: <563296.patch.7617a09a6f8c@nixpkgs.nixlore.dev>
References: <563296@nixpkgs.nixlore.dev> <563296.patch.7617a09a6f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563296#discussion_r4010470709
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkcd-font/package.nix b/pkgs/by-name/xk/xkcd-font/package.nix
> @@ -5,15 +5,15 @@
> [...]
> +  version = "2026.2";
>  
>    src = fetchFromGitHub {
>      owner = "ipython";
>      repo = "xkcd-font";
> -    rev = "5632fde618845dba5c22f14adc7b52bf6c52d46d";
> -    hash = "sha256-1DgSx2L+OpXuPVSXbbl/hcZUyBK9ikPyGWuk6wNzlwc=";
> +    rev = "v${finalAttrs.version}";

this should use `tag` now that we have a release
