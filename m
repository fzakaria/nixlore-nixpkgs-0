From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: fix build with Python 3.14
Date: Sat, 18 Jul 2026 15:38:45 +0000
Message-ID: <543234.c5011848671@nixpkgs.nixlore.dev>
In-Reply-To: <543234@nixpkgs.nixlore.dev>
References: <543234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543234#issuecomment-5011848671
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543234`
Commit: [`09f4c87b79f75b337e50059e50f75cfc44cf067a`](https://github.com/NixOS/nixpkgs/commit/09f4c87b79f75b337e50059e50f75cfc44cf067a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09f4c87b79f75b337e50059e50f75cfc44cf067a..pull/543234/head))
Merge: [`2f398db0c250c27fbfedd78b22150599c5bf05a5`](https://github.com/NixOS/nixpkgs/commit/2f398db0c250c27fbfedd78b22150599c5bf05a5)

Triggered by @hoh (404665)
Logs: https://github.com/hoh/nixpkgs-review-gha/actions/runs/29646506593/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- python314Packages.executorch
:white_check_mark: 7 packages built:

- python313Packages.executorch
- python313Packages.torchao
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python314Packages.torchao
- python314Packages.unsloth
- python314Packages.unsloth-zoo

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.torchao
- python314Packages.torchao
