From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/README: refactor and shorten
Date: Thu, 01 Oct 2026 10:13:54 +0000
Message-ID: <567803.rc4154268563@nixpkgs.nixlore.dev>
In-Reply-To: <567803.rc4147655632@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev> <567803.rc4147655632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803#discussion_r4154268563
X-GitHub-Login: MattSturgeon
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

You can force a single line break in markdown without a full paragraph break, either end a line with multiple spaces `  `, or "escape" the end of the line with a `\`. But that's **not** what the one-sentence-per-line rule is about.

One-sentence-per-line is about source formatting, and making markdown source code easier to maintain and review. We usually still want the _rendered output_ to join sentences into one line (or rather, wrap based on screen width).
