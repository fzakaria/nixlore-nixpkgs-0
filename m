From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.18 -> 2.19.0
Date: Tue, 15 Sep 2026 19:25:43 +0000
Message-ID: <563156.c5686820046@nixpkgs.nixlore.dev>
In-Reply-To: <563156@nixpkgs.nixlore.dev>
References: <563156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563156#issuecomment-5686820046
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563156 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.transformer-engine --package python313Packages.transformer-engine.tests --package python314Packages.transformer-engine.tests --package python314Packages.transformer-engine`
Commit: `13535fa1a35fbb21372a2e04d1da1551ed81d074`

---
### `x86_64-linux`

  ✅ 4 tests built:

- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withOutNcclEp
- python313Packages.transformer-engine.tests.withNvshmem

  ✅ 1 package built:

- python313Packages.transformer-engine
