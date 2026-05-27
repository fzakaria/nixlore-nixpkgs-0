From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dufs: 0.45.0 -> 0.46.0
Date: Wed, 27 May 2026 00:52:11 +0000
Message-ID: <524651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524651
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`dufs`: 0.45.0 -> 0.46.0

Upstream release: https://github.com/sigoden/dufs/releases/tag/v0.46.0 (2026-05-07).

Built and ran locally on `x86_64-linux`:

```
$ nix-build -A dufs
...
test result: ok. 22 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out
$ result/bin/dufs --version
dufs 0.46.0
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (N/A — Linux)
- [x] Tested, as applicable: package test suite passes (22/22) via `versionCheckHook` + cargo checks
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — no reverse deps
- [x] Tested execution of all binary files added or changed: `result/bin/dufs --version` -> `dufs 0.46.0`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524651
base-commit: c0523a4c8f49c51cc8a6accb47cb33cea4334ef1
