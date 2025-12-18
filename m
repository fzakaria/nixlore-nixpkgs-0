From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] karakeep: 0.27.0 -> 0.29.1 and add (gnu)tar for CLI command
Date: Thu, 18 Dec 2025 09:28:07 +0000
Message-ID: <470153.r3591674806@nixpkgs.nixlore.dev>
In-Reply-To: <470153@nixpkgs.nixlore.dev>
References: <470153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470153#pullrequestreview-3591674806
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have a hash mismatch on the pnpm deps. @tetov, could you please check?

```
error: hash mismatch in fixed-output derivation '/nix/store/fl0la2l1a60xq6pc9zj6rybgsxmibc1s-karakeep-pnpm-deps.drv':
         specified: sha256-rFMLmqPEvP6Vn7VNmE2tGsnv9YPMaL1aktwTsnjv5+M=
            got:    sha256-7JN7kekxpOuSKlnvl6hY2SM7z+fSCJcDYhti1BZHNaA=
```
