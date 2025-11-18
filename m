From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.fsrs4anki-helper: init at 24.06.3-unstable-2025-01-28
Date: Tue, 18 Nov 2025 03:14:17 +0000
Message-ID: <458360.rc2536161977@nixpkgs.nixlore.dev>
In-Reply-To: <458360.patch.c4ceca2a72f5@nixpkgs.nixlore.dev>
References: <458360@nixpkgs.nixlore.dev> <458360.patch.c4ceca2a72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458360#discussion_r2536161977
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      - Flatten future due cards to a selected number of reviews per day.
> +      - Steps Stats quantify your short-term memory performance and recommend learning steps.
> +    '';
> +    homepage = "https://github.com/open-spaced-repetition/fsrs4anki-helper";
> +    downloadPage = "https://ankiweb.net/shared/info/759844606";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eljamm ];
> +    platforms = lib.platforms.all;

```suggestion
```

Done in `buildAnkiAddon`.
