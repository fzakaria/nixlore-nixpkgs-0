From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.10.2 -> 0.11.0
Date: Sat, 04 Oct 2025 20:09:50 +0000
Message-ID: <448598.c3368511936@nixpkgs.nixlore.dev>
In-Reply-To: <448598@nixpkgs.nixlore.dev>
References: <448598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448598#issuecomment-3368511936
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've arrived at pretty much the same derivation then.

Your branch's latest commit built:
```console
nix-build \
-I nixpkgs=https://github.com/GaetanLepage/nixpkgs/archive/52047c30129eb1bd860a5549f2b2b2d61e0dbfbc.tar.gz \
--expr 'with import <nixpkgs> { }; python313Packages.vllm'
```
evidenced in [Build #4583603](https://nixbuild.net/builds/4583603?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg__yz0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFELPhlwISJAgAEiA4dKRXrXCVgWiWM3FKGxLLS9tbX3NqOpgsqU3PGJYpPRpAvnl8-KD9UgRqomGiIVH6OX7zCFcHeEzBkBvd2mQEvX0ttUEnjlUiKtf0zfw1Vyz1LMDIKKxmC_WFPQzQPCljDSIiCiDR5vpLIVkYUl6K8Sq8zMrqydo03DmUXKdXsJ3a2tTStQ==)

I wrote an update script this afternoon, can you add it in to your branch? https://github.com/daniel-fahey/nixpkgs/blob/f171f16d13e40f686549b4f173c71fb35f2047d1/pkgs/development/python-modules/vllm/update.sh
