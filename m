From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 08:31:43 +0000
Message-ID: <567803.rc4153377738@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147672186@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147672186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4153377738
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

> An alternative formulation (outside of this PR): [paotsaq@a36cdb4](https://github.com/paotsaq/nixpkgs/commit/a36cdb41d78b35269a540f69f6f115adb4117a2b)

SGTM
