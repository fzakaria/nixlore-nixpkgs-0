From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 13:28:29 +0000
Message-ID: <440400.rc2327399395@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2327363129@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2327363129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327399395
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -24,6 +24,8 @@
>  
>  - GCC 9, 10, 11, and 12 have been removed, as they have reached end‐of‐life upstream and are no longer supported.
>  
> +- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was highly likely broken anyway.

I am a native speaker and write things like this regularly, although I suppose I cannot rule out that this is due to pernicious German influence from Nixpkgs. Grammatically, it’s perfectly fine. It perhaps has a slightly less fluid feeling than something like “but it is highly likely that it was broken anyway”, but on the other hand, the additional verbosity there is awkward in its own way. (I’d say “It perhaps has …” is an example of the same kind of pattern and it happened naturally just now!)

I personally think it’s fine – certainly within the realm of “release editors can adjust it if they would prefer a different wording”.
