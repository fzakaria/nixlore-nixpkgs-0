From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [haskell-updates] ghc: 9.8.4 -> 9.10.2 / stackage LTS 23.27 -> LTS 24.2
Date: Sun, 03 Aug 2025 16:29:54 +0000
Message-ID: <429212.c3148535404@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212#issuecomment-3148535404
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question is whether we want to do this right away.

I know I'm late to the party, but I am concerned about the increasing drift between `haskellPackages` and `pkgsStatic.haskellPackages`, because the latter is still pinned to GHC 9.4. I think we should fix TH on `pkgsStatic` first, before doing another bump of the default GHC version, especially considering that we have a ready to go PR for the fix by now.
