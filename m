From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 11:28:25 +0000
Message-ID: <567803.rc4154858477@nixpkgs.nixlore.dev>
In-Reply-To: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4154858477
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,36 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
>  ```
>  
> -To load the documentation development environment automatically when entering that directory:
> +### Live preview
>  
> -1. Install [`nix-direnv`](https://search.nixos.org/packages?channel=unstable&query=nix-direnv#show=nix-direnv)
> -1. Set up direnv in the documentation directory:
> +Within the developer environment, run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.

If I was nitpicking, this is an example of a paragraph break we don't need:
```suggestion
```
