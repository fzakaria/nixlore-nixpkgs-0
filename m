From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: enable types doc-comments rendering for the nixpkgs manual
Date: Sat, 03 Oct 2026 14:33:13 +0000
Message-ID: <569842.rc4173552312@nixpkgs.nixlore.dev>
In-Reply-To: <569842.r5401233176@nixpkgs.nixlore.dev>
References: <569842@nixpkgs.nixlore.dev> <569842.r5401233176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173552312
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -4,6 +4,10 @@ Option types are a way to put constraints on the values a module option
>  can take. Types are also responsible of how values are merged in case of
>  multiple value definitions.
>  
> +::: {.note}
> +Type documentation is moving to the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-types).

Can we further emphasize that this is _in progress_? Something like:
```suggestion
Documentation for `lib.types` is currently being moved to the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-types).
```

This can later be updated to "has been moved" when complete; if going with my [other suggestion](https://github.com/NixOS/nixpkgs/pull/569842#discussion_r4173542519), that's the point I'd expect the old docs to be removed.
