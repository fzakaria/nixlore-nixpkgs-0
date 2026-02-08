From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python3Packages.cbor2: 5.7.0 -> 5.8.0
Date: Sun, 08 Feb 2026 13:20:47 +0000
Message-ID: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update cbor2 from 5.7.0 to 5.8.0.

### Changes in 5.8.0

- Added readahead buffering to C decoder for improved performance (20-140% improvement)
- Fixed Python decoder not preserving share index when decoding array items containing
nested shareable tags
- Reset shared reference state at the start of each top-level encode/decode operation

[Changelog](https://github.com/agronholm/cbor2/releases/tag/5.8.0)

## Things done

- Built on platform:
- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] x86_64-darwin
- [ ] aarch64-darwin
- Tested, as applicable:
- [ ] [NixOS tests] in [nixos/tests].
- [ ] [Package tests] at `passthru.tests`.
- [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
- [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
- [ ] Module addition: when adding a new NixOS module.
- [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

### Additional testing

- Verified encode/decode functionality in Python
- Built reverse dependencies: `aiocoap`, `remarshal`, `cattrs`, `autobahn` (all passed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488331
base-commit: b6053bd31c76d74b28409ec7ce8aa4af6d160b7e
