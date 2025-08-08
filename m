From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-button-colours: init at 2.1.1
Date: Fri, 08 Aug 2025 18:15:52 +0000
Message-ID: <430284.rc2263724570@nixpkgs.nixlore.dev>
In-Reply-To: <430284.patch.6ccd594e9ba6@nixpkgs.nixlore.dev>
References: <430284@nixpkgs.nixlore.dev> <430284.patch.6ccd594e9ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430284#discussion_r2263724570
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

Maybe something more descriptive like "Change the colours of the answer buttons"?
