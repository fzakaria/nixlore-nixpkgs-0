From: "valyntyler" <valyntyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziFlavors.gruvbox-dark: init
Date: Sat, 03 Jan 2026 02:36:13 +0000
Message-ID: <473362.rc2658664914@nixpkgs.nixlore.dev>
In-Reply-To: <473362.rc2644804778@nixpkgs.nixlore.dev>
References: <473362@nixpkgs.nixlore.dev> <473362.rc2644804778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473362#discussion_r2658664914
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

This is above my pay grade in terms of nix expressions, but I trust it works :)))
