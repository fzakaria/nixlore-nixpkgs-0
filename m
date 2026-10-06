From: "NidasioAlberto" <NidasioAlberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel_9: 9.1.1 -> 9.2.0
Date: Tue, 06 Oct 2026 10:14:06 +0000
Message-ID: <570828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570828
X-GitHub-Login: NidasioAlberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #541610. 

I run the patch on x86_64-linux, aarch64-linux, aarch64-darwin. They failed and then I updated the hashes in example.nix.

I tested this on a private large codebase that used bazel to build cpp, rust and python with different toolchains, also cross-platform.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570828
base-commit: 24149febc01640a614b51b59cfddd09e975d33ff
