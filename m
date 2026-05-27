From: "hclsys" <hclsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mprocs: 0.9.2 -> 0.9.3
Date: Wed, 27 May 2026 01:38:42 +0000
Message-ID: <524660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524660
X-GitHub-Login: hclsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Bumps `mprocs` to the latest upstream release [v0.9.3](https://github.com/pvolok/mprocs/releases/tag/v0.9.3) (2026-05-20).

Verified locally on `x86_64-linux`:

```
$ nix-build -A mprocs
...
Executing versionCheckPhase
Successfully managed to find version 0.9.3 in the output of the command .../bin/mprocs --version
mprocs 0.9.3
Finished versionCheckPhase
/nix/store/xjlq5fp6859rwpjy912i37l0miqx4wq4-mprocs-0.9.3
```

`versionCheckHook` passes, so the built binary reports the expected version.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (N/A — Linux)
- [x] Tested, as applicable: `versionCheckHook` passes (`mprocs --version` -> `mprocs 0.9.3`)
- [x] Tested compilation of all packages that depend on this change: no reverse dependencies
- [x] Tested execution of all binary files added or changed: `result/bin/mprocs --version` -> `mprocs 0.9.3`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524660
base-commit: 2364b834d8a5c80fd302f295aff24db3087f21c7
