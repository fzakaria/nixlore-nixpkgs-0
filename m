From: "axiomwtf" <axiomwtf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] simplepkg: init at 0.1.0
Date: Sat, 22 Aug 2026 00:09:03 +0000
Message-ID: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `simplepkg`, a small fish-based declarative package manager wrapper around
`/etc/nixos/packages.nix`. Source: https://github.com/void01n/simple-pkg (tag v0.1.0).

## Things done

- [x] Built on platform: x86_64-linux
- [ ] aarch64-linux
- [ ] aarch64-darwin
- [ ] Tested via NixOS test(s)
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files in `./result/bin/` — ran `pkg list`
      against a real `packages.nix` and confirmed correct output
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md

---

**AI assistance disclosure:** Some parts of `package.nix` and the
`maintainer-list.nix` entry were drafted with assistance from Claude (Anthropic,
Claude Sonnet 5) — commits carry `Assisted-by:` trailers accordingly. I reviewed
the derivation logic, ran the build locally (`nix build .#simplepkg`), resolved
the correct source hash, and manually tested the resulting binary's basic
functionality before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555243
base-commit: 7046523d382bd39e287a214e4949e28cb8fa3dbd
