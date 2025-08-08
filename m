From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-button-colours: init at 2.1.1
Date: Fri, 08 Aug 2025 18:19:56 +0000
Message-ID: <430284.rc2263730637@nixpkgs.nixlore.dev>
In-Reply-To: <430284.patch.6ccd594e9ba6@nixpkgs.nixlore.dev>
References: <430284@nixpkgs.nixlore.dev> <430284.patch.6ccd594e9ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430284#discussion_r2263730637
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/anki-button-colours/default.nix b/pkgs/games/anki/addons/anki-button-colours/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "teaqu";
> +    repo = "anki-button-colours";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-PI2Whtm5/q/X4cnFyANjFQtErOXqdDTSBWPXJjlyTj8=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Button colours for Anki";

It would be nice to provide an example for changing the config like is done here: https://github.com/NixOS/nixpkgs/blob/fe160d408a55b77bf10830b39e5f4c5ea8fc6314/pkgs/games/anki/addons/local-audio-yomichan/default.nix#L38-L67

Especially since this add-on doesn't have UI for changing the config (which would end up giving the user what they need to put into their Nix code once the config write fails).
