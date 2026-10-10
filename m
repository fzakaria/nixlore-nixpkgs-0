From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Sat, 10 Oct 2026 05:26:05 +0000
Message-ID: <571984.rc4236550568@nixpkgs.nixlore.dev>
In-Reply-To: <571984.rc4234537101@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.rc4234537101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4236550568
X-GitHub-Login: jmbaur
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

added!
