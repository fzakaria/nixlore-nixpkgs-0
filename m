From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] visualvm: 2.2 -> 2.2.1
Date: Mon, 04 May 2026 08:27:37 +0000
Message-ID: <516376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516376
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes: https://visualvm.github.io/relnotes.html
GitHub release: https://github.com/oracle/visualvm/releases/tag/2.2.1

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`?
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of binary (`./result/bin/visualvm --help` runs and reports usage; full GUI not tested on headless aarch64)
- [ ] Added release notes entry (not applicable — minor version bump, no breaking changes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

###### nixpkgs-review

Result of `nixpkgs-review wip` on `aarch64-linux`:

```
1 package built:
  visualvm

0 packages failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516376
base-commit: a58377983fabe0a90da0d7ca3adb3e09522e56b5
