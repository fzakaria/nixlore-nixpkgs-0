From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.hie-bios: use latest hackage version
Date: Thu, 12 Mar 2026 04:09:08 +0000
Message-ID: <498910.c4043792386@nixpkgs.nixlore.dev>
In-Reply-To: <498910@nixpkgs.nixlore.dev>
References: <498910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498910#issuecomment-4043792386
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that we disable tests for hie-bios, we have low confidence that this actually works in practice, right?

Oh so that is why my "use latest hie-bios on 9.14" override was failing at the test suite - it already failed before and we just disabled the tests but I lost the dontCheck with my override.
Made 9.14 hie-bios work as before https://github.com/NixOS/nixpkgs/commit/34f316a97a3e0e69bea9b44cd1142f7e73557437 

I'll see if I can make the tests not fail in the first place since I poked around there recently: https://github.com/haskell/hie-bios/pull/487
