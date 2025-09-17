From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callPackage: preserve functionArgs
Date: Wed, 17 Sep 2025 18:48:43 +0000
Message-ID: <443442.rc2356444866@nixpkgs.nixlore.dev>
In-Reply-To: <443442.rc2355165824@nixpkgs.nixlore.dev>
References: <443442@nixpkgs.nixlore.dev> <443442.rc2355165824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443442#discussion_r2356444866
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -107,29 +107,35 @@ let
>        # is that nix has no way to "passthrough" args while preserving the reflection
>        # info that callPackage uses to determine the arguments).

> I think `haskellPackages` could probably be ported to `makeScopeWithSplicing` and I have been planning to do this at some point™ for a long time, but never got around to it.

Same, although not as long as you, surely.

> I am somewhat fearful that such a change would require breaking existing behavior, though.

Same!

Good to know that the intent is there, though, maybe I will experiment with it a bit eventually.
