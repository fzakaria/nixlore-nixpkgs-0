From: "valyntyler" <valyntyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Fri, 26 Dec 2025 20:44:29 +0000
Message-ID: <473362.rc2648653218@nixpkgs.nixlore.dev>
In-Reply-To: <473362.rc2644804778@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.rc2644804778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2648653218
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/flavors/default.nix b/pkgs/by-name/ya/yazi/flavors/default.nix
> @@ -0,0 +1,4 @@
> +{ callPackage, ... }:
> +{
> +  gruvbox-dark = callPackage ./gruvbox-dark { };
> +}

> Why not simplify with auto importing a la plugins? Reduces chance of conflicts and mistakes later, even if a small set.

Oh the answer to that is very simple. I don't know how :sweat_smile:
