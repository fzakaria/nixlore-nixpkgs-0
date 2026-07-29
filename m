From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Wed, 29 Jul 2026 20:28:54 +0000
Message-ID: <544612.rc3677824837@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r3677824837
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  meta = {
> +    description = "Display kanji's stroke order when hovering over it in the style of jisho.org";
> +    longDescription = ''
> +      The package must be configured to select the list of names of note types whose cards will have their kanji's stroke order shown.
> +
> +      - The names are case-insensitive, matched using the fnmatch library, read more about it to make (relatively) complex patterns.
> +      - The characters *, ?, [ and ] are special, so their use in notetypes schemas needs carefullness

Instead of explaining everything, `https://github.com/soleuniverse101/anki-jisho-strokes/blob/${finalAttrs.src.rev}/addon/config.md` can be linked to.
