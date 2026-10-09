From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 21:04:13 +0000
Message-ID: <571984.rc4234537101@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4234537101
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -38,15 +38,43 @@ might write:
> [...]
> +program loads them at run time and needs `CHICKEN_REPOSITORY_PATH` to find them.
> +
> +`chicken` puts its runtime in the `lib` output, and eggs put what is only used
> +to build against them in `dev`.
> +
> +## Cross-Compilation {#sec-chicken-cross}
> +
> +The example above and the eggs of CHICKEN 5 and 6 cross-compile, for example

There's no build or install phase in the example, so cross-compiling doesn't really do much here (AFAIK). Maybe add a `csc hello.scm`, or something like that, for a stronger argument.
