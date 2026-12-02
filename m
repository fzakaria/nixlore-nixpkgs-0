From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unbreak packages on darwin (8/8)
Date: Wed, 02 Dec 2026 10:54:16 +0000
Message-ID: <596464.c7343145885@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464#issuecomment-7343145885
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596464 --build-args='--show-trace --verbose'`
Commit: [`d946977fb58e5db05790233823c488465e650c0d`](https://github.com/NixOS/nixpkgs/commit/d946977fb58e5db05790233823c488465e650c0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d946977fb58e5db05790233823c488465e650c0d..pull/596464/head))
Merge: [`ef57f4d065ae88c4a283b8100f1c2fb3d2986ef5`](https://github.com/NixOS/nixpkgs/commit/ef57f4d065ae88c4a283b8100f1c2fb3d2986ef5)

Triggered by @DaVinci42 (4347318)
Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/46835099625/attempts/8

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- smpq
- stormlib
- libaosd
- devilutionx

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- l8w8jwt
- smpq
- stormlib
- libaosd
- devilutionx

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.fastnlo-toolkit
- python314Packages.fastnlo-toolkit
:white_check_mark: 12 packages built:

- conglomerate
- docuseal
- fastnlo-toolkit
- kokkos
- l8w8jwt
- libaosd
- minc_tools
- minc_widgets
- monosat
- packr
- smpq
- stormlib
