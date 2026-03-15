From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Sun, 15 Mar 2026 09:24:37 +0000
Message-ID: <498641.c4062643351@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#issuecomment-4062643351
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498641`
Commit: [`eb14b8a8968a119674d9d790d08dd09dd53e2f50`](https://github.com/NixOS/nixpkgs/commit/eb14b8a8968a119674d9d790d08dd09dd53e2f50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb14b8a8968a119674d9d790d08dd09dd53e2f50..pull/498641/head))
Merge: [`82954bec1950a31a4040aefeb957ac44358ef19d`](https://github.com/NixOS/nixpkgs/commit/82954bec1950a31a4040aefeb957ac44358ef19d)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23107297098

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist

  :white_check_mark: 27 packages built:

- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist

  :white_check_mark: 27 packages built:

- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh
