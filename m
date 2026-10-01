From: "paotsaq" <paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 11:31:03 +0000
Message-ID: <567803.rc4154878972@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147655632@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147655632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4154878972
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -30,55 +33,38 @@ nix-repl> :doc lib.mapAttrsToList
> [...]
> -```ShellSession
> -$ cd /path/to/nixpkgs
> -$ nix-build doc
> -```
> +The Nixpkgs manual is rendered by [nixos-render-docs](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`)
>  
> -If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
> +Its index is [`nav.json`](https://github.com/NixOS/nixpkgs/blob/master/doc/nav.json).

Okay – that makes perfect sense! Only now did the rule _really click_, but I would argue that it really must be clarified that it refers to source rather than rendered output.
