From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Fri, 05 Sep 2025 15:53:11 +0000
Message-ID: <440400.rc2325461433@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2325396632@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2325396632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2325461433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -26,6 +26,8 @@
>  
>  - GCC 9, 10, 11, and 12 have been removed, as they have reached end‐of‐life upstream and are no longer supported.
>  
> +- GHC 8.6.5 and its package set have been removed. It was only used to bootstrap GHC for PowerPC, but this was highly likely broken anyway.

> (#439258 inits support for that, I assume that's why I got pinged?)

Yeah, I just wanted to make you aware of what's going on here, because it's at least related. And of course, if you had any specific insight. This specific drop might not influence you at all, because you'd not use this version's bindist anyway.

Will change the release note, that makes sense.
