From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: improve overriding
Date: Sat, 04 Jul 2026 10:51:02 +0000
Message-ID: <538272.c4881678095@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272#issuecomment-4881678095
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 538272`
Commit: [`9144c6c4fb4491ca7192c88c355ca0f604fc4114`](https://github.com/NixOS/nixpkgs/commit/9144c6c4fb4491ca7192c88c355ca0f604fc4114) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9144c6c4fb4491ca7192c88c355ca0f604fc4114..pull/538272/head))
Merge: [`2bf570fff4c484a7605ff9a449b9924b770916a9`](https://github.com/NixOS/nixpkgs/commit/2bf570fff4c484a7605ff9a449b9924b770916a9)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/28703757323/attempts/1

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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3

  :white_check_mark: 4 packages built:

- tests.fetchgit.prefetch-git-no-add-path
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11_v4
- tests.testers.runCommand.bork
