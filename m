From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Tue, 01 Sep 2026 16:52:46 +0000
Message-ID: <544612.rc3906403885@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.8dcfb82e75cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r3906403885
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix b/pkgs/by-name/an/anki/addons/jisho-kanji-stroke-order/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  preInstall = ''
> +    cd addon
> +  '';
> +
> +  meta = {
> +    description = "Display kanji's stroke order when hovering over it in the style of jisho.org";
> +    longDescription = ''
> +      This addon must be configured to apply to certain note types. The options to configure this add-on can be found [here](https://github.com/soleuniverse101/anki-jisho-strokes/blob/main/addon/config.md).

```suggestion
      This add-on must be configured to apply to certain note types. The options to configure this add-on can be found [here](https://github.com/soleuniverse101/anki-jisho-strokes/blob/${finalAttrs.src.rev}/addon/config.md).
```
