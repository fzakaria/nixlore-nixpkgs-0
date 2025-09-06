From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 13:14:51 +0000
Message-ID: <440400.rc2327366357@nixpkgs.nixlore.dev>
In-Reply-To: <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327366357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -24,6 +24,8 @@
>  
>  - GCC 9, 10, 11, and 12 have been removed, as they have reached end‐of‐life upstream and are no longer supported.
>  
> +- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was highly likely broken anyway.

I guess

```suggestion
- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was probably broken anyway.
```
