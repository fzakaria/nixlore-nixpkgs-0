From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.harfile: init at 0.4.0
Date: Fri, 22 May 2026 08:36:43 +0000
Message-ID: <522950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522950
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `harfile` Python library at 0.4.0. Required as a transitive dependency for an upcoming `schemathesis` packaging effort.

<https://github.com/schemathesis/harfile>

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For new packages: Added a release notes entry if relevant
- [x] Tested, as applicable:
  - [x] [`nix.conf`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html) configuration changes are tested via `nixos-rebuild build` or `nix-build`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522950
base-commit: 1f5a62ea007185cc75f0596668d6824a052f06ed
