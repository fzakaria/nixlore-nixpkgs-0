From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fs: fix build with setuptools 83 and Python 3.14
Date: Sun, 13 Sep 2026 02:36:00 +0000
Message-ID: <562745.c5650281793@nixpkgs.nixlore.dev>
In-Reply-To: <562745@nixpkgs.nixlore.dev>
References: <562745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562745#issuecomment-5650281793
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 562745`
Commit: [`f628b0233bdc4a603a92441a982403f4ffba85ce`](https://github.com/NixOS/nixpkgs/commit/f628b0233bdc4a603a92441a982403f4ffba85ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f628b0233bdc4a603a92441a982403f4ffba85ce..pull/562745/head))
Merge: [`d903c8d6b3f72ebfbee201862659c7e835c89af4`](https://github.com/NixOS/nixpkgs/commit/d903c8d6b3f72ebfbee201862659c7e835c89af4)

Logs: https://github.com/brianmcgillion/nixpkgs-review-gha/actions/runs/34733087824/attempts/1

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml

  :x: 3 packages failed to build:

- python313Packages.gcp-storage-emulator
- python314Packages.gcp-storage-emulator
- unblob

  :white_check_mark: 6 packages built:

- python313Packages.fs
- python313Packages.fs-s3fs
- python313Packages.pyfatfs
- python314Packages.fs
- python314Packages.fs-s3fs
- python314Packages.pyfatfs

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml

  :x: 3 packages failed to build:

- python313Packages.gcp-storage-emulator
- python314Packages.gcp-storage-emulator
- unblob

  :white_check_mark: 6 packages built:

- python313Packages.fs
- python313Packages.fs-s3fs
- python313Packages.pyfatfs
- python314Packages.fs
- python314Packages.fs-s3fs
- python314Packages.pyfatfs

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml

  :x: 2 packages failed to build:

- python313Packages.gcp-storage-emulator
- python314Packages.gcp-storage-emulator

  :white_check_mark: 7 packages built:

- python313Packages.fs
- python313Packages.fs-s3fs
- python313Packages.pyfatfs
- python314Packages.fs
- python314Packages.fs-s3fs
- python314Packages.pyfatfs
- unblob
