From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texstudio: 4.9.2 -> 4.9.3
Date: Wed, 06 May 2026 02:58:13 +0000
Message-ID: <517114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517114
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes: https://texstudio-org.github.io/CHANGELOG.html
GitHub release: https://github.com/texstudio-org/texstudio/releases/tag/4.9.3

Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf` ?
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested basic functionality of binary (`./result/bin/texstudio --version` attempts to start but core dumps due to missing display; full GUI not tested on headless aarch64)
- [ ] Added release notes entry (not applicable — minor version bump, no breaking changes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

nixpkgs-review

Result of `nixpkgs-review wip` on `aarch64-linux`:
```text
1 package built:
  texstudio

0 packages failed to build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517114
base-commit: ed67bc86e84e51d4a88e73c7fd36006dc876476f
