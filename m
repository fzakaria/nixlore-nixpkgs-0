From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: Misc cleanup
Date: Sun, 27 Sep 2026 08:49:26 +0000
Message-ID: <567371.rc4114702252@nixpkgs.nixlore.dev>
In-Reply-To: <567371.patch.d06348039d2f@nixpkgs.nixlore.dev>
References: <567371@nixpkgs.nixlore.dev> <567371.patch.d06348039d2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567371#discussion_r4114702252
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -7,19 +7,20 @@ This directory houses the source files for the Nixpkgs manual.
> [...]
> -Documentation about Nixpkgs belongs here, this includes 'getting-started'-guides and 'onboarding-guides' for *using* Nixpkgs and the language frameworks it ships.
> +Documentation about Nixpkgs belongs here. This includes getting started guides and onboarding guides for *using* Nixpkgs and the language frameworks it ships.
>  
>  Write **guides** task-first: lead with a working example, then explain in prose.
>  Write **reference** as the specification of functions and attributes.
>  
> -We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with `:doc` in `nix repl`.
> +We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with {command}`:doc TERM` in {command}`nix repl`.

Rather than using a placeholder, it'd be great to give an actual usage example:
````suggestion
We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with the `:doc` command in `nix repl`, e.g.:

```
nix-repl> :l <nixpkgs>
nix-repl> :doc lib.mapAttrsToList
```
````
