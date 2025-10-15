From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Wed, 15 Oct 2025 08:47:59 +0000
Message-ID: <440774.rc2431673987@nixpkgs.nixlore.dev>
In-Reply-To: <440774.patch.b6be8a03a76d@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev> <440774.patch.b6be8a03a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#discussion_r2431673987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -203,9 +203,4 @@ else
>            Also note that withLLVM has been renamed to useLLVM for consistency with
>            the GHC Nix expressions.'';
>      };
> -    pos = __curPos;

The removal of `pos` seems unintended.
