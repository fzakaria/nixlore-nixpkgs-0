From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixVersions: drop nix_2_28 and nix_2_30
Date: Sun, 28 Jun 2026 17:49:31 +0000
Message-ID: <536372.rc3488296557@nixpkgs.nixlore.dev>
In-Reply-To: <536372@nixpkgs.nixlore.dev>
References: <536372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536372#discussion_r3488296557
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -59,7 +59,7 @@ rec {
>    };
>    parse = pkgs.lib.recurseIntoAttrs {
>      nix_latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
> -    nix_2_28 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_28; };
> +    stable = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.stable; };

I guess this could be done in a separate PR that's also easier to backport.
