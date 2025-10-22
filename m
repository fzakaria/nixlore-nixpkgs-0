From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.5.3 -> 7.5.4
Date: Wed, 22 Oct 2025 11:52:38 +0000
Message-ID: <454274.r3365439317@nixpkgs.nixlore.dev>
In-Reply-To: <454274@nixpkgs.nixlore.dev>
References: <454274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454274#pullrequestreview-3365439317
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Darwin failures happen because I build with strict sandbox and not with relaxed sandbox.

## `nixpkgs-review` result for [#454274](https://github.com/NixOS/nixpkgs/pull/454274)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454274`
Commit: [`e4510bcb30d6f6e135a85f381f1d7971edaa328c`](https://github.com/NixOS/nixpkgs/commit/e4510bcb30d6f6e135a85f381f1d7971edaa328c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4510bcb30d6f6e135a85f381f1d7971edaa328c..pull/454274/head))
Merge: [`65cd66cd8163fe956d2b1ba174ba5492692913a0`](https://github.com/NixOS/nixpkgs/commit/65cd66cd8163fe956d2b1ba174ba5492692913a0)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18713839342

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- atomic-operator
- atomic-operator.dist
- ilspycmd
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- powershell
- powershell-editor-services
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- atomic-operator
- atomic-operator.dist
- ilspycmd
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- powershell
- powershell-editor-services
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ilspycmd
- powershell-editor-services

  :white_check_mark: 1 package built:

- powershell

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ilspycmd

  :white_check_mark: 2 packages built:

- powershell
- powershell-editor-services

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
