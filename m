From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ledgerblue: fix by dropping unused `future` dep
Date: Sat, 30 Aug 2025 19:10:07 +0000
Message-ID: <438702.c3239477901@nixpkgs.nixlore.dev>
In-Reply-To: <438702@nixpkgs.nixlore.dev>
References: <438702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438702#issuecomment-3239477901
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438702`
Commit: `dc06a0111f776a15c951439321ab1e25670f7e9a`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ledger-agent (python313Packages.ledger-agent)
- ledger-agent.dist (python313Packages.ledger-agent.dist)
- python312Packages.ledger-agent
- python312Packages.ledger-agent.dist
- python312Packages.ledgerblue
- python312Packages.ledgerblue.dist
- python313Packages.ledgerblue
- python313Packages.ledgerblue.dist

----

All fail because of nfcpy. If I apply #438671 too, everything builds just fine.
