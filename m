From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slack-sdk: disable failing tests on darwin
Date: Sun, 15 Nov 2026 12:44:43 +0000
Message-ID: <588578.c6894508229@nixpkgs.nixlore.dev>
In-Reply-To: <588578@nixpkgs.nixlore.dev>
References: <588578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588578#issuecomment-6894508229
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 588578`
Commit: [`bc16070e16f44cde52c81a348a971841e7b21f4b`](https://github.com/NixOS/nixpkgs/commit/bc16070e16f44cde52c81a348a971841e7b21f4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc16070e16f44cde52c81a348a971841e7b21f4b..pull/588578/head))
Merge: [`520750101eb339e6c1009954c546c617140d1b70`](https://github.com/NixOS/nixpkgs/commit/520750101eb339e6c1009954c546c617140d1b70)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/43713971747/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- kirocrew
- ntfy
- prowler
- python314Packages.slack-sdk
:white_check_mark: 2 packages built:

- krr
- python313Packages.slack-sdk
