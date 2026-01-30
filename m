From: "roquess" <roquess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add TuringDB package
Date: Fri, 30 Jan 2026 17:43:30 +0000
Message-ID: <485413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413
X-GitHub-Login: roquess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR adds a new package, **TuringDB**, to Nixpkgs. TuringDB is a graph database designed for high-performance and scalable data storage with vector support. The package is licensed under BSL-1.1, so `NIXPKGS_ALLOW_UNFREE=1` is required to build it.

The PR includes:
- `pkgs/applications/databases/turingdb/default.nix` — the package definition.
- Update to `pkgs/top-level/all-packages.nix` to include TuringDB.
- `.gitignore` update to exclude execution outputs (`turingdb.out/`).

## Platforms tested

- Built on `x86_64-linux` (NixOS)
- Verified basic functionality: running `./result/bin/turingdb` starts the server and creates required directories under `$HOME/.turing`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485413
base-commit: 0bf452395a05b5a3252006f089dc68d03b7b0306
