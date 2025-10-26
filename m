From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Sun, 26 Oct 2025 20:34:57 +0000
Message-ID: <455992.c3448907076@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3448907076
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455992`
Commit: [`be1bd8885db6e7e6f0f09b30d8023ec84852706f`](https://github.com/NixOS/nixpkgs/commit/be1bd8885db6e7e6f0f09b30d8023ec84852706f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be1bd8885db6e7e6f0f09b30d8023ec84852706f..pull/455992/head))
Merge: [`b8aa8347bd9e72922c86b27876fb1d78c90e526a`](https://github.com/NixOS/nixpkgs/commit/b8aa8347bd9e72922c86b27876fb1d78c90e526a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18823162599

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.hyperscan
- python312Packages.hyperscan.dist
- python313Packages.hyperscan
- python313Packages.hyperscan.dist

  :white_check_mark: 4 packages built:

- hyperscan
- hyperscan.dev
- rimsort
- todds

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.hyperscan
- python312Packages.hyperscan.dist
- python313Packages.hyperscan
- python313Packages.hyperscan.dist

  :white_check_mark: 2 packages built:

- hyperscan
- hyperscan.dev

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
