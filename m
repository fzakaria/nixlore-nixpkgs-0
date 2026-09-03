From: "BryanFRD" <BryanFRD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lfsx: init at 1.14.1
Date: Thu, 03 Sep 2026 07:36:09 +0000
Message-ID: <559416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559416
X-GitHub-Login: BryanFRD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LFSX is a self-hosted Git LFS server written in Rust. Objects are stored once across
repositories, addressed by digest, with optional zstd compression and encryption at rest, file
locking, and permissions delegated to the upstream forge (GitHub, GitLab, Gitea, Forgejo).
https://lfsx.dev

The package builds two binaries, the server and the `lfsx` CLI.

`versionCheckProgram` points at `lfsx` because `lfsx-server` does not implement `--version` yet,
it starts serving instead (FerrLabs/LFSX#304).

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559416
base-commit: 83befa852b7a4afc3976fd4e268062464da971ba
