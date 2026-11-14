From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.20.2 -> 2.21.0
Date: Sat, 14 Nov 2026 10:25:48 +0000
Message-ID: <587764.c6875881388@nixpkgs.nixlore.dev>
In-Reply-To: <587764@nixpkgs.nixlore.dev>
References: <587764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587764#issuecomment-6875881388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587764 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.transformer-engine.tests --package python313Packages.transformer-engine --package python314Packages.transformer-engine --package python314Packages.transformer-engine.tests`
Commit: `5e780c607c73129c474eeeb10ca97ee6353f3c29`

---
### `x86_64-linux`

  ✅ 8 tests built:

- python313Packages.transformer-engine.tests.withCusolvermp
- python313Packages.transformer-engine.tests.withMpi
- python313Packages.transformer-engine.tests.withOutNcclEp
- python314Packages.transformer-engine.tests.withMpi
- python314Packages.transformer-engine.tests.withOutNcclEp
- python313Packages.transformer-engine.tests.withNvshmem
- python314Packages.transformer-engine.tests.withNvshmem
- python314Packages.transformer-engine.tests.withCusolvermp

  ✅ 2 packages built:

- python313Packages.transformer-engine
- python314Packages.transformer-engine
