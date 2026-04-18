From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brickstore: 2024.12.3 -> 2026.3.2
Date: Sat, 18 Apr 2026 15:51:34 +0000
Message-ID: <502314.rc3105427347@nixpkgs.nixlore.dev>
In-Reply-To: <502314.rc3105419045@nixpkgs.nixlore.dev>
References: <502314@nixpkgs.nixlore.dev> <502314.rc3105419045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502314#discussion_r3105427347
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
> @@ -11,18 +11,15 @@
> [...]
>  }:
> -let
> -  inherit (libsForQt5) qcoro;
> -in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "brickstore";
> -  version = "2024.12.3";
> +  version = "2026.3.2";

Oh oops, thats my bad... Forget i said anything :)
