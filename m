From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Wed, 11 Nov 2026 19:57:50 +0000
Message-ID: <519608.rc4542643398@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4542643398
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +    pnpm
> +    pnpmConfigHook
> +    makeWrapper
> +    copyDesktopItems
> +    # electron-builder writes caches under $HOME.
> +    writableTmpDirAsHomeHook
> +    # node-gyp for the better-sqlite3 rebuild.
> +    python3

```suggestion
    python3
    jq
```
