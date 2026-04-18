From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brickstore: 2024.12.3 -> 2026.3.2
Date: Sat, 18 Apr 2026 15:49:50 +0000
Message-ID: <502314.rc3105425253@nixpkgs.nixlore.dev>
In-Reply-To: <502314.rc3105419045@nixpkgs.nixlore.dev>
References: <502314@nixpkgs.nixlore.dev> <502314.rc3105419045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502314#discussion_r3105425253
X-GitHub-Login: wishstudio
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

But this new version _is_ the official tagged release version (https://github.com/rgriebl/brickstore/releases/tag/v2026.3.2)  as well as the previous version here. So I don't think using `unstable-` version tag is appropriate.
