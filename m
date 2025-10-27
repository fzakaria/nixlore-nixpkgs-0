From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 11:08:22 +0000
Message-ID: <455992.c3450738686@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3450738686
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455992`
Commit: [`f56b11e4ea804b389296692bc26dddb338be9a46`](https://github.com/NixOS/nixpkgs/commit/f56b11e4ea804b389296692bc26dddb338be9a46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f56b11e4ea804b389296692bc26dddb338be9a46..pull/455992/head))
Merge: [`c7c28b6ca659b74b9690b4ca2ec5d05d0fc403e0`](https://github.com/NixOS/nixpkgs/commit/c7c28b6ca659b74b9690b4ca2ec5d05d0fc403e0)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18838209066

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
