From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Tue, 14 Oct 2025 09:58:12 +0000
Message-ID: <439323.rc2428588871@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#discussion_r2428588871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -67,10 +67,7 @@ let
>      ghc963
>      ghc967
>      ghc984
> -    ghc9101
> -    ghc9102
>      ghc9103
> -    # exclude ghc9121 due to severe miscompilation bug

So we didn't even include GHC 9.12.1 in the release set, because of a "severe miscompilation bug". I don't think it makes sense to delay dropping it.

I'll rebase this PR later this week, once the new cycle has started and once we have cherry-picked the recent GHC removals from staging onto haskell-updates.
