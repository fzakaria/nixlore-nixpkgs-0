From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: patch for compatibility with semaphore-compat-2.0.0
Date: Sun, 14 Jun 2026 16:18:26 +0000
Message-ID: <531658.rc3409848938@nixpkgs.nixlore.dev>
In-Reply-To: <531658.patch.f394a62a653f@nixpkgs.nixlore.dev>
References: <531658@nixpkgs.nixlore.dev> <531658.patch.f394a62a653f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531658#discussion_r3409848938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -106,7 +123,19 @@ with haskellLib;
>            # to bogus references to some dependencies.

This comment is now in the wrong place.
