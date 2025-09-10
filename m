From: "jpinz" <jpinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.hass-swipe-navigation: init at 1.15.6
Date: Wed, 10 Sep 2025 16:46:22 +0000
Message-ID: <441805.rc2337326662@nixpkgs.nixlore.dev>
In-Reply-To: <441805.rc2337298343@nixpkgs.nixlore.dev>
References: <441805@nixpkgs.nixlore.dev> <441805.rc2337298343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441805#discussion_r2337326662
X-GitHub-Login: jpinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hass-swipe-navigation/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hass-swipe-navigation/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "hass-swipe-navigation";

Should be good now! Thanks for the suggestion!
