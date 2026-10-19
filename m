From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:06:55 +0000
Message-ID: <519608.rc4318874979@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318874979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +# (electron-vite + electron-builder --dir + native modules rebuilt against
> +# nixpkgs electron headers). The derivation never invokes the project's
> +# direct @electron/rebuild CLI (the route that SIGILL'd in the stalled
> +# nixpkgs PR #519608); electron-builder's internal rebuild handles natives,
> +# steered to the nix headers via npm_config_nodedir.
> +#
> +# The flake selects the same Electron major as package.json. better-sqlite3
> +# is rebuilt against that Electron's headers to keep the native ABI consistent.

```suggestion
```
