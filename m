From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Wed, 01 Apr 2026 09:52:00 +0000
Message-ID: <504509.c4168895608@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4168895608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging maintainers of all packages failing to build right now (with the exception of everything that fails to build because of `criterion` or `pandoc`):

#### Maintained Linux packages with build failure

- [x] [hledger-interest](https://hydra.nixos.org/eval/1824066?filter=hledger-interest) @peti
  - [[🐧❌]](https://hydra.nixos.org/build/325271578) [toplevel](https://hydra.nixos.org/eval/1824066?filter=hledger-interest)
  - [[🐧❌]](https://hydra.nixos.org/build/325267497) [haskellPackages](https://hydra.nixos.org/eval/1824066?filter=haskellPackages.hledger-interest)
- [x] [hledger-web](https://hydra.nixos.org/eval/1824066?filter=hledger-web) @maralorn
  - [[🐧❌]](https://hydra.nixos.org/build/325271579) [toplevel](https://hydra.nixos.org/eval/1824066?filter=hledger-web)
  - [[🐧❌]](https://hydra.nixos.org/build/325267525) [haskellPackages](https://hydra.nixos.org/eval/1824066?filter=haskellPackages.hledger-web)
- [x] [[🐧❌]](https://hydra.nixos.org/build/325268560) [haskellPackages.mighttpd2](https://hydra.nixos.org/eval/1824066?filter=haskellPackages.mighttpd2) @sternenseemann
- [x] [pandoc](https://hydra.nixos.org/eval/1824066?filter=pandoc) @maralorn @sternenseemann
  - [[🐧❗]](https://hydra.nixos.org/build/325271607) [toplevel](https://hydra.nixos.org/eval/1824066?filter=pandoc)
  - [[🐧❌]](https://hydra.nixos.org/build/325269089) [haskellPackages](https://hydra.nixos.org/eval/1824066?filter=haskellPackages.pandoc)

#### Maintained Linux packages with failed dependency
- [x] [spacecookie](https://hydra.nixos.org/eval/1824066?filter=spacecookie) @sternenseemann
  - [[🐧❗]](https://hydra.nixos.org/build/325271682) [toplevel](https://hydra.nixos.org/eval/1824066?filter=spacecookie)
  - [[🐧❗]](https://hydra.nixos.org/build/325270283) [haskellPackages](https://hydra.nixos.org/eval/1824066?filter=haskellPackages.spacecookie)
