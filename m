From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:11:23 +0000
Message-ID: <519608.rc4318914175@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318914175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +  packageJson = builtins.fromJSON (builtins.readFile (grimoire-src + "/package.json"));
> +
> +  # The pnpm lockfile links @grimoire/social-types from
> +  # ../grimoire-social/packages/social-types, and electron.vite.config.ts
> +  # aliases the same path. Materialize the sibling checkout next to the
> +  # unpacked source, IDENTICALLY in the pnpm fetcher and the main build:
> +  # pnpm validates the out-of-tree importer in both.

```suggestion
```
