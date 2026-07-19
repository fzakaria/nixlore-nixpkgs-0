From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] any-listen: init at 0.7.1
Date: Sun, 19 Jul 2026 07:27:57 +0000
Message-ID: <529016.rc3610111918@nixpkgs.nixlore.dev>
In-Reply-To: <529016.patch.0c8c84d4fd69@nixpkgs.nixlore.dev>
References: <529016@nixpkgs.nixlore.dev> <529016.patch.0c8c84d4fd69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529016#discussion_r3610111918
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/any-listen/package.nix b/pkgs/by-name/an/any-listen/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  pnpm_10_29_2,
> +  pnpmConfigHook,
> +  commandLineArgs ? "",
> +}:
> +
> +let
> +  electron = electron_40;
> +  pnpm = pnpm_10_29_2;

pnpm 10.29.2 is outdated, I suggest `pnpm_10` instead. Upstream uses `electron-builder@26.15.3` so it should work
