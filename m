From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] fetchPnpmDeps: fetch all deps on pnpm 12.7+ -
Date: Sat, 10 Oct 2026 16:55:24 +0000
Message-ID: <572432.c6099934770@nixpkgs.nixlore.dev>
In-Reply-To: <572432@nixpkgs.nixlore.dev>
References: <572432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572432#issuecomment-6099934770
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6329a68`](https://github.com/Defelo/nixpkgs-review-gha/commit/6329a68ddf674cb91eb7025970c78a36d6b10399))

Command: `nixpkgs-review pr 572432 --additional-package zulip.pnpmDeps --additional-package zulip`
Commit: [`da9662826dd4be04c080890e5b50802833d2c853`](https://github.com/NixOS/nixpkgs/commit/da9662826dd4be04c080890e5b50802833d2c853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da9662826dd4be04c080890e5b50802833d2c853..pull/572432/head))
Merge: [`aa8c719c8e110be7813ecf00107d4698327c6bfd`](https://github.com/NixOS/nixpkgs/commit/aa8c719c8e110be7813ecf00107d4698327c6bfd)

Triggered by @connor-grady (50903811)
Logs: https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/38069201003/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm-workspaces.legacy
- zulip.pnpmDeps
- tests.pnpm.pnpm-workspaces.structured
- zulip

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- zulip.pnpmDeps
- zulip

---
### `x86_64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- zulip
:x: 1 package failed to build:

- tests.pnpm.pnpm_12_v4
:white_check_mark: 5 packages built:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- zulip.pnpmDeps

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- zulip
:x: 1 package failed to build:

- tests.pnpm.pnpm_12_v4
:white_check_mark: 5 packages built:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- zulip.pnpmDeps
