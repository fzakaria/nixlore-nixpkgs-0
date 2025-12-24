From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Wed, 24 Dec 2025 05:03:59 +0000
Message-ID: <473362.rc2644804778@nixpkgs.nixlore.dev>
In-Reply-To: <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.patch.a0877fad588b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2644804778
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/default.nix b/pkgs/by-name/ya/yazi/flavors/default.nix
> @@ -0,0 +1,4 @@
> +{ callPackage, ... }:
> +{
> +  gruvbox-dark = callPackage ./gruvbox-dark { };
> +}

Why not simplify with auto importing a la plugins? Reduces chance of conflicts and mistakes later, even if a small set.
