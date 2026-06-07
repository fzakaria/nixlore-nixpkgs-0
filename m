From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.debug.runTests: exclude tests.tests from test cases
Date: Sun, 07 Jun 2026 20:05:50 +0000
Message-ID: <529236.c4643954579@nixpkgs.nixlore.dev>
In-Reply-To: <529236@nixpkgs.nixlore.dev>
References: <529236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529236#issuecomment-4643954579
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529236`
Commit: [`d7b04cbe14b0b24c4c1e991ce1887e83ec631e76`](https://github.com/NixOS/nixpkgs/commit/d7b04cbe14b0b24c4c1e991ce1887e83ec631e76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7b04cbe14b0b24c4c1e991ce1887e83ec631e76..pull/529236/head))
Merge: [`3572c81c14d3b6692550be9a2d457df849bbefaf`](https://github.com/NixOS/nixpkgs/commit/3572c81c14d3b6692550be9a2d457df849bbefaf)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/27103113121

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests
