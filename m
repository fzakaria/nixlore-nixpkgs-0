From: "Sulfiore" <Sulfiore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Tue, 29 Jul 2025 18:07:32 +0000
Message-ID: <429417.rc2240592310@nixpkgs.nixlore.dev>
In-Reply-To: <429417.rc2240568845@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.rc2240568845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2240592310
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +appimageTools.wrapType2 rec {
> +  pname = "deezer-desktop";
> +  version = "7.0.120";
> +  arch = "x86_64";
> +
> +

I tried to use `nix fmt` but it wants a flake.
