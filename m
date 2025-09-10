From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.hass-swipe-navigation: init at 1.15.6
Date: Wed, 10 Sep 2025 16:33:18 +0000
Message-ID: <441805.rc2337298343@nixpkgs.nixlore.dev>
In-Reply-To: <441805@nixpkgs.nixlore.dev>
References: <441805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441805#discussion_r2337298343
X-GitHub-Login: mweinelt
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

```suggestion
  pname = "swipe-navigation";
```

We can just name it like that. The scope is clear. Also rename the directory (and attribute), then drop `passthru.entrypoint`.
