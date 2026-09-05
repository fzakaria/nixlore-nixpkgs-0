From: "J0G" <J0G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quickshell: 0.3.0 -> 0.3.1
Date: Sat, 05 Sep 2026 12:35:57 +0000
Message-ID: <560201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560201
X-GitHub-Login: J0G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## Description of changes

Bump quickshell to 0.3.1. Upstream changelog: https://git.outfoxxed.me/quickshell/quickshell/releases/tag/v0.3.1 — this release is mostly crash/UAF fixes (NetworkManager wireless-network list churn, ScriptModel handling, session-lock crashes on sleep/wake/DPMS).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Sandboxing enabled in `nix.conf`? `sandbox = true`
- Tested, as applicable:
  - [x] `nix build .#quickshell` succeeds
  - [ ] `nixpkgs-review rev HEAD`
  - [x] Ran `./result/bin/quickshell --version`, confirms `0.3.1`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560201
base-commit: 91ed4f3c16d1cfa525f2468e3e227a50f9b79b94
