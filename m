From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Fri, 05 Sep 2025 15:24:26 +0000
Message-ID: <440400.rc2325396632@nixpkgs.nixlore.dev>
In-Reply-To: <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.patch.b138d0aec792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2325396632
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -26,6 +26,8 @@
>  
>  - GCC 9, 10, 11, and 12 have been removed, as they have reached end‐of‐life upstream and are no longer supported.
>  
> +- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for PowerPC, but this was highly likely broken anyway.

Just "PowerPC" is not specific enough: I have a PowerPC machine at home, but it isn't able to build the actual target for which support is getting removed here. (#439258 inits support for that, I assume that's why I got pinged?)

```suggestion
- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for powerpc64le, but this was highly likely broken anyway.
```
