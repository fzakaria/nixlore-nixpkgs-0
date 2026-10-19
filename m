From: "m4rc2a" <m4rc2a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sapcli: init at 1.0.0-unstable-2026-10-19
Date: Mon, 19 Oct 2026 22:43:41 +0000
Message-ID: <576151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576151
X-GitHub-Login: m4rc2a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `sapcli`, a command line interface for interaction with SAP tools, together with its missing runtime dependency `python3Packages.pyodata`.

Upstream `sapcli` does not publish versioned release tags yet; the only tag is a moving `latest` pre-release. The package is therefore pinned to the current master commit as `1.0.0-unstable-2026-10-19`.

- `python3Packages.pyodata`: init at 1.12.1 (295 tests passed)
- `sapcli`: init at 1.0.0-unstable-2026-10-19 (3215 tests passed)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] `nix-build -A python3Packages.pyodata`
  - [x] `nix-build -A sapcli`
  - [x] `./result/bin/sapcli --version`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576151
base-commit: 03d281ee022f4976b5be9f79badaebadc5d23e7e
