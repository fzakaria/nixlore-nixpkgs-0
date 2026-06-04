From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 04 Jun 2026 17:38:17 +0000
Message-ID: <521260.c4624672209@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4624672209
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `store` package version 0.7.21 has just been released, which should fix the issue for the liquidhaskell-packages mentioned above:

[[🐧❗]](https://hydra.nixos.org/build/330641206) [haskellPackages.liquid-fixpoint](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquid-fixpoint) @ulysses4ever
[[🐧❗]](https://hydra.nixos.org/build/330641209) [haskellPackages.liquidhaskell](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquidhaskell) @ulysses4ever
[[🐧❗]](https://hydra.nixos.org/build/330641208) [haskellPackages.liquidhaskell-boot](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquidhaskell-boot) @ulysses4ever
