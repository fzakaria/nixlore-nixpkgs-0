From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] archisteamfarm: rename, move to by-name
Date: Tue, 03 Feb 2026 23:55:12 +0000
Message-ID: <486744.rc2761550019@nixpkgs.nixlore.dev>
In-Reply-To: <486744.patch.b619192b1366@nixpkgs.nixlore.dev>
References: <486744@nixpkgs.nixlore.dev> <486744.patch.b619192b1366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486744#discussion_r2761550019
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -301,6 +301,7 @@ mapAliases {
>    arc-browser = throw "arc-browser was removed due to being unmaintained"; # Added 2025-09-03
>    archi = throw "'archi' has been removed, since its upstream maintainers do not want it packaged"; # Added 2025-11-18
>    archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
> +  ArchiSteamFarm = warnAlias "ArchiSteamFarm has been renamed to/replaced by 'archisteamfarm'" archisteamfarm; # Added 2026-01-31

Given that this is stable:

```suggestion
  ArchiSteamFarm = archisteamfarm; # Added 2026-01-31
```
