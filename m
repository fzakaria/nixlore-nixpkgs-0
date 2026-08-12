From: "ErenAri" <ErenAri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] aegisbpf: init at 0.10.0-unstable-2026-08-12
Date: Wed, 12 Aug 2026 09:51:22 +0000
Message-ID: <551808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808
X-GitHub-Login: ErenAri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `aegisbpf`, a BPF-LSM runtime-security agent (file/network policy enforcement with race-free in-kernel `-EPERM`, OCSF output) — upstream: https://github.com/ErenAri/Aegis-BPF. New leaf package under `pkgs/by-name/ae/aegisbpf/` (x86_64-linux), plus a maintainer entry.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of the binary in `./result/bin/` (`aegisbpf version` runs).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Automation/AI disclosure

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this package was produced with **AI assistance (Claude Code, model `claude-opus-4-8`)** under my direction; the commits carry an `Assisted-by: Claude Code (claude-opus-4-8)` trailer. I (@ErenAri) am the responsible person accountable for this contribution and will answer review questions directly.

Confidence in correctness was established through automated verification (as the policy permits in lieu of full manual review): the package builds hermetically in a `nixos/nix` sandbox with **no network and no `/sys/kernel/btf`** access, producing a working binary (`aegisbpf version`), and `nixpkgs-vet` + the eval/build CI pass. The packaged upstream project (AegisBPF) is my own.

Apologies for overwriting the template on the first submission — restored here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551808
base-commit: 5851ce0e762e82650b8f0c739cc990dc3f135ee3
