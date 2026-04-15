From: "unchidev" <unchidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chordsketch: init at 0.2.0
Date: Wed, 15 Apr 2026 10:56:45 +0000
Message-ID: <510263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510263
X-GitHub-Login: unchidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [chordsketch](https://github.com/koedame/chordsketch), a Rust
implementation of the [ChordPro](https://www.chordpro.org/) file format
parser and renderer. It reads `.cho` files and renders them to plain
text, HTML, or PDF output.

- **Homepage**: https://github.com/koedame/chordsketch
- **License**: MIT
- **Platforms**: x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

## Build verification

Verified locally on x86_64-linux (nixpkgs unstable):
```
$ nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.callPackage ./pkgs/by-name/ch/chordsketch/package.nix {}'
/nix/store/k12yqg7dq9r865lzq7njmrik88mr58p6-chordsketch-0.2.0

$ result/bin/chordsketch --version
chordsketch 0.2.0
```
## Things done

- [x] Built on x86_64-linux
- [ ] Built on aarch64-linux (CI will verify)
- [ ] Built on x86_64-darwin (CI will verify)
- [ ] Built on aarch64-darwin (CI will verify)
- [x] `nix-shell -p nix-init -- nix-init` was **not** used (manual derivation)
- [x] Checked that `meta.maintainers` is set (empty for now — I don't have a nixpkgs maintainer handle yet)
- [x] Tested the binary runs correctly
- [x] No nixpkgs review request (first-time contributor)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510263
base-commit: a823321be7137cdfaba8efb8ea2c68ec77fa7073
