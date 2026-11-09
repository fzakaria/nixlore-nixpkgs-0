From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.outlines-core: fix build with system oniguruma
Date: Mon, 09 Nov 2026 14:24:13 +0000
Message-ID: <585433.c6742437158@nixpkgs.nixlore.dev>
In-Reply-To: <585433@nixpkgs.nixlore.dev>
References: <585433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585433#issuecomment-6742437158
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 585433`
Commit: [`965aa335078ffec5f0eb77a7d2d3eb4b96ba8c45`](https://github.com/NixOS/nixpkgs/commit/965aa335078ffec5f0eb77a7d2d3eb4b96ba8c45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/965aa335078ffec5f0eb77a7d2d3eb4b96ba8c45..pull/585433/head))
Merge: [`3baf91b7a37bc112f27b1ced126e51688b3c8963`](https://github.com/NixOS/nixpkgs/commit/3baf91b7a37bc112f27b1ced126e51688b3c8963)

Triggered by @MiniHarinn (52773156)
Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/42619851021/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- python313Packages.vllm
- python313Packages.kserve
- vllm
- python313Packages.torchrl
:white_check_mark: 3 packages built:

- python313Packages.outlines-core
- python313Packages.outlines
- python314Packages.outlines-core

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python314Packages.outlines-core
- python313Packages.outlines-core
- python313Packages.outlines

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.outlines
- python313Packages.outlines-core
- python314Packages.outlines-core
