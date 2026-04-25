From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sat, 25 Apr 2026 13:07:05 +0000
Message-ID: <513339.rc3141972618@nixpkgs.nixlore.dev>
In-Reply-To: <513339.patch.3d85c9981338@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev> <513339.patch.3d85c9981338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#discussion_r3141972618
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -185,7 +185,7 @@ rec {
>    };
>    parse = pkgs.lib.recurseIntoAttrs {
>      nix_latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
> -    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };
> +    stable = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.stable; };

We should also bump the pinned nixpkgs revision used in CI probably to catch 2.34 there. I think the CI is still on 2.33
