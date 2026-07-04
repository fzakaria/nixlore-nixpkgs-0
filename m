From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: improve overriding
Date: Sat, 04 Jul 2026 00:03:45 +0000
Message-ID: <538272.c4879936269@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272#issuecomment-4879936269
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 538272`
Commit: [`833dd5d1d8ac4deeea8e1c6d96c94246c60a8806`](https://github.com/NixOS/nixpkgs/commit/833dd5d1d8ac4deeea8e1c6d96c94246c60a8806) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/833dd5d1d8ac4deeea8e1c6d96c94246c60a8806..pull/538272/head))
Merge: [`6bec8436d12182b062aeab6595984d7111b5510a`](https://github.com/NixOS/nixpkgs/commit/6bec8436d12182b062aeab6595984d7111b5510a)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/28688515650/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.testers.runCommand.bork

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.testers.runCommand.bork

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 3 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-fixup-state-db
- tests.testers.runCommand.bork

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4

  :white_check_mark: 3 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-fixup-state-db
- tests.testers.runCommand.bork
