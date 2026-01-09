From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deckboard: init at 3.1.4
Date: Fri, 09 Jan 2026 19:58:21 +0000
Message-ID: <478413.rc2677464494@nixpkgs.nixlore.dev>
In-Reply-To: <478413.patch.9c1e913c7fcb@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev> <478413.patch.9c1e913c7fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413#discussion_r2677464494
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deckboard/package.nix b/pkgs/by-name/de/deckboard/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      asar
> +      (buildPackages.wrapGAppsHook3.override { inherit makeWrapper; })
> +    ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Stream-deck alternative that turns tablet devices into a stream deck";

```suggestion
    description = "Stream-deck alternative that turns tablet devices into a stream deck";
```
Also it's probably better to keep the spelling of `Stream-deck` consistent, so choose one version please :)
