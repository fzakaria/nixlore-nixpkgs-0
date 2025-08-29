From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix 2.24 removal
Date: Fri, 29 Aug 2025 13:58:53 +0000
Message-ID: <437039.rc2310243253@nixpkgs.nixlore.dev>
In-Reply-To: <437039.rc2307217250@nixpkgs.nixlore.dev>
References: <437039@nixpkgs.nixlore.dev> <437039.rc2307217250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437039#discussion_r2310243253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -147,7 +147,7 @@ rec {
>    parse = pkgs.lib.recurseIntoAttrs {
>      latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
>      lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
> -    nix_2_24 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };
> +    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };

See https://github.com/NixOS/nixpkgs/pull/438271
