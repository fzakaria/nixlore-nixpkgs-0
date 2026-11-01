From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 14:01:50 +0000
Message-ID: <524420.rc4435946253@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.d7431098cac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4435946253
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  lib,
> +  nodejs,
> +  php85,
> +  php85Packages,
> +  stdenvNoCC,
> +  yarnConfigHook,
> +  nix-update-script,
> +  dataDir ? "/var/lib/pelican-panel",

```suggestion
  dataDir ? "/var/lib/pelican",
```

Shouldn't that be the same dir as in the module?
