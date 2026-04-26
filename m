From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions: drop nix_2_28 and nix_2_30
Date: Sun, 26 Apr 2026 15:39:50 +0000
Message-ID: <513339.rc3143722499@nixpkgs.nixlore.dev>
In-Reply-To: <513339.rc3141972618@nixpkgs.nixlore.dev>
References: <513339@nixpkgs.nixlore.dev> <513339.rc3141972618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513339#discussion_r3143722499
X-GitHub-Login: Mic92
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

I checked, ci/pinned.json rev 02f3fa03 already has nixVersions.latest = 2.34.5
