From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.hass-swipe-navigation: init at 1.15.6
Date: Wed, 10 Sep 2025 16:05:34 +0000
Message-ID: <441805.rc2337238324@nixpkgs.nixlore.dev>
In-Reply-To: <441805@nixpkgs.nixlore.dev>
References: <441805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441805#discussion_r2337238324
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hass-swipe-navigation/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hass-swipe-navigation/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.entrypoint = "swipe-navigation.js";
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/zanna-37/hass-swipe-navigation/releases/tag/v${version}";
> +    description = "Swipe through Home Assistant Dashboard views on mobile.";

```suggestion
    description = "Swipe through Home Assistant Dashboard views on mobile";
```
