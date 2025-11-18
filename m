From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Tue, 18 Nov 2025 13:49:49 +0000
Message-ID: <462247.c3547732339@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3547732339
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dunno what branch this needs to go against yet

Should target staging going by the "5001+" rebuilds label 

> Doesn't apply on GHC 9.8, needs manual backport

As in, patch fails? Then let's add a `versionAtLeast`. 9.10 is the default anyway (which is why this causes so many rebuilds) so I think the few if any people people wanting this platform/ghc can just update ghc
