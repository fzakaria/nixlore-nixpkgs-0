From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] lemmy-ui: 0.19.19 -> 0.19.20
Date: Fri, 30 Oct 2026 22:12:57 +0000
Message-ID: <581127.c6534603117@nixpkgs.nixlore.dev>
In-Reply-To: <581127@nixpkgs.nixlore.dev>
References: <581127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581127#issuecomment-6534603117
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 581127 -a lemmy-server.tests`
Commit: [`d2e47633ba64fd6b586e079edf187a56dbdb8d2a`](https://github.com/NixOS/nixpkgs/commit/d2e47633ba64fd6b586e079edf187a56dbdb8d2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2e47633ba64fd6b586e079edf187a56dbdb8d2a..pull/581127/head))
Merge: [`27d0a397033d5e78ace160aedf29856bb03c2fa2`](https://github.com/NixOS/nixpkgs/commit/27d0a397033d5e78ace160aedf29856bb03c2fa2)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/41126059477/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lemmy-server
- lemmy-server.tests.lemmy-server
- lemmy-ui

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lemmy-server.tests.lemmy-server

  :white_check_mark: 2 packages built:

- lemmy-server
- lemmy-ui

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- lemmy-server
- lemmy-server.tests.lemmy-server

  :white_check_mark: 1 package built:

- lemmy-ui
