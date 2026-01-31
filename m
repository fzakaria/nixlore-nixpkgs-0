From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.auto-sync: init at version 1.1.2-unstable-2023-11-20
Date: Sat, 31 Jan 2026 22:36:01 +0000
Message-ID: <483786.rc2750130569@nixpkgs.nixlore.dev>
In-Reply-To: <483786.patch.5408d06232e3@nixpkgs.nixlore.dev>
References: <483786@nixpkgs.nixlore.dev> <483786.patch.5408d06232e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483786#discussion_r2750130569
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/auto-sync/default.nix b/pkgs/by-name/an/anki/addons/auto-sync/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-BCD2rJgoeSCenJByMtB6xZxWqQtY5vMGG6dd/AiQnRM=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Auto sync your Anki cards while the app is idle.
> +    '';

```suggestion
    description = "Auto sync your collection while Anki is idle";
```

`meta.description` shouldn't end with punctuation. I also think "collection" could be a more accurate descriptor of what is being synced.
