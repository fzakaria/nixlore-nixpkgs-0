From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 12:00:21 +0000
Message-ID: <567803.rc4155106744@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4154860136@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4154860136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4155106744
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,36 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
> -   ```
> +If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
>  
> -#### Live preview
> +### Building the docs
>  
> -Run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual: it rebuilds on every change and reloads the page in your browser automatically.
> +To build the documentation, run `nix-build doc`.

Removed it on https://github.com/NixOS/nixpkgs/pull/567803/changes/7c280f091ae846b040767cc4b2b14e6c6e557ec2
