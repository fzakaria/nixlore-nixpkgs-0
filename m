From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 08:26:21 +0000
Message-ID: <567803.rc4153335332@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147672186@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147672186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4153335332
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,38 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
> +Within the developer environment, run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.
>  
> -   ```ShellSession
> -   $ cd doc
> -   $ echo "use nix" > .envrc
> -   $ direnv allow
> -   ```
> +Changes to the renderer `pkgs/by-name/ni/nixos-render-docs` need a manual restart: run `devmode` again.

> Do we ever use the abbreviation?

If you couldn't find any matches, then maybe not. I assume it is sometimes used colloquially (out of tree, in informal/verbal discussions), but maybe doesn't need explicit documentation. Happy to review that as a separate PR.
