From: "ahernandezjr" <ahernandezjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rimsort: 1.0.47 -> 1.0.73
Date: Tue, 03 Mar 2026 23:51:10 +0000
Message-ID: <496387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496387
X-GitHub-Login: ahernandezjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Goal**: Update package to [1.0.73](https://github.com/RimSort/RimSort/releases/tag/v1.0.73) to obtain steam integration features (first implemented in [1.0.49](https://github.com/RimSort/RimSort/releases/tag/v1.0.49) and also further fixes since then.
**Updates**: Update to recent release, add test packages to satisfy more test completions, and fix steam-run.path to fit new steam-run schema for client wrapping when on Linux specifically.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Added more test libraries to complete more Rimsort tests
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496387
base-commit: 0f19c2f39a1ae9a14f0d5f84152bbe5ea0544d01
