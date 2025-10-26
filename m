From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Sun, 26 Oct 2025 22:41:32 +0000
Message-ID: <455992.c3448980172@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3448980172
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455992`
Commit: [`afaa1736fc6c8a568b20918448a137a2a0896cbc`](https://github.com/NixOS/nixpkgs/commit/afaa1736fc6c8a568b20918448a137a2a0896cbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afaa1736fc6c8a568b20918448a137a2a0896cbc..pull/455992/head))
Merge: [`129f1116bf84c1fca8d3ff03a55ed0a010a0b16b`](https://github.com/NixOS/nixpkgs/commit/129f1116bf84c1fca8d3ff03a55ed0a010a0b16b)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18824463690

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
