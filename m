From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.19 -> 2.20.2
Date: Thu, 08 Oct 2026 07:15:09 +0000
Message-ID: <570641.c6054675864@nixpkgs.nixlore.dev>
In-Reply-To: <570641@nixpkgs.nixlore.dev>
References: <570641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570641#issuecomment-6054675864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570641 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.transformer-engine.tests --package python314Packages.transformer-engine --package python314Packages.transformer-engine.tests --package python313Packages.transformer-engine`
Commit: `2b548eaed091d54500db58db2c7ee82b82ebe3d6`

---
### `x86_64-linux`

  ✅ 8 tests built:

- python314Packages.transformer-engine.tests.withOutNcclEp
- python314Packages.transformer-engine.tests.withCusolvermp
- python314Packages.transformer-engine.tests.withMpi
- python314Packages.transformer-engine.tests.withNvshmem
- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withNvshmem
- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withOutNcclEp

  ✅ 2 packages built:

- python314Packages.transformer-engine
- python313Packages.transformer-engine
