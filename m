From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] fetchPnpmDeps: pin SQLite to 3.51.2 to fix hashes broken by the SQLite bump
Date: Fri, 06 Nov 2026 15:47:11 +0000
Message-ID: <580769.c6688928381@nixpkgs.nixlore.dev>
In-Reply-To: <580769@nixpkgs.nixlore.dev>
References: <580769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580769#issuecomment-6688928381
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`126122b`](https://github.com/Defelo/nixpkgs-review-gha/commit/126122b6acd6f9dab44087a9aa95ec7775aba1d2))

Command: `nixpkgs-review pr 580769`
Commit: [`b7f3d4db0e1aff01b4880e7c8c967b0192281b01`](https://github.com/NixOS/nixpkgs/commit/b7f3d4db0e1aff01b4880e7c8c967b0192281b01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7f3d4db0e1aff01b4880e7c8c967b0192281b01..pull/580769/head))
Merge: [`d75cf4a0a2f3c79efe3b38cf02c9ea68e1d20694`](https://github.com/NixOS/nixpkgs/commit/d75cf4a0a2f3c79efe3b38cf02c9ea68e1d20694)

Triggered by @arunoruto (21687187)
Logs: https://github.com/arunoruto/nixpkgs-review-gha/actions/runs/42227890336/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm-workspaces.structured

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 7 packages failed to build:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
:white_check_mark: 1 package built:

- tests.pnpm.pnpm-fixup-state-db
