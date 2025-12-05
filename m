From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: resolve shellcheck warnings
Date: Fri, 05 Dec 2025 22:05:17 +0000
Message-ID: <466869.c3618750460@nixpkgs.nixlore.dev>
In-Reply-To: <466869@nixpkgs.nixlore.dev>
References: <466869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466869#issuecomment-3618750460
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466869 -p nixosTests.swap-file-btrfs -p nixosTests.swap-partition -p nixosTests.swap-random-encryption -p nixosTests.swapspace`
Commit: [`0b4d78e5be4ff48aff2db10e0fa9a2da013da3ba`](https://github.com/NixOS/nixpkgs/commit/0b4d78e5be4ff48aff2db10e0fa9a2da013da3ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b4d78e5be4ff48aff2db10e0fa9a2da013da3ba..pull/466869/head))
Merge: [`c0ae239887d467c6c13d132a90fdb8471c452c32`](https://github.com/NixOS/nixpkgs/commit/c0ae239887d467c6c13d132a90fdb8471c452c32)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/19977058507

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- nixosTests.swap-file-btrfs
- nixosTests.swap-partition
- nixosTests.swap-random-encryption
- nixosTests.swapspace

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nixosTests.swap-file-btrfs
- nixosTests.swap-partition
- nixosTests.swap-random-encryption
- nixosTests.swapspace

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.swap-file-btrfs
- nixosTests.swap-partition
- nixosTests.swap-random-encryption

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- nixosTests.swap-file-btrfs
- nixosTests.swap-partition
- nixosTests.swap-random-encryption
