From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] wordpress: add new release, drop unmaintained version, upgrade packages
Date: Wed, 15 Jul 2026 17:04:52 +0000
Message-ID: <539351.rc3589284242@nixpkgs.nixlore.dev>
In-Reply-To: <539351.patch.cecf6b0c7c4a@nixpkgs.nixlore.dev>
References: <539351@nixpkgs.nixlore.dev> <539351.patch.cecf6b0c7c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539351#discussion_r3589284242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -1,10 +1,6 @@
>  { callPackage }:
>  builtins.mapAttrs (_: callPackage ./generic.nix) rec {
> -  wordpress = wordpress_6_9;
> -  wordpress_6_7 = {
> -    version = "6.7.5";
> -    hash = "sha256-IS9B6kwjWLYLybmWG2Ym5+JAgFExMqhcEQsJJF2puXg=";
> -  };
> +  wordpress = wordpress_7_0;

I don't think this can be backported.
