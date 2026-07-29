From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Wed, 29 Jul 2026 20:20:45 +0000
Message-ID: <544612.rc3677779905@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r3677779905
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  pnpmConfigHook,
> +}:
> +let
> +  pnpm = pnpm_11;
> +in
> +anki-utils.buildAnkiAddon (finalAttrs: {
> +  pname = "jisho-kanji-stroke-order";
> +  version = "1.1.3";

In my opinion, it would be better to use unstable versioning, so there can be a working update script. (info on update scripts at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)
