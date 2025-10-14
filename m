From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Tue, 14 Oct 2025 17:05:37 +0000
Message-ID: <451929.c3402846016@nixpkgs.nixlore.dev>
In-Reply-To: <451929@nixpkgs.nixlore.dev>
References: <451929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451929#issuecomment-3402846016
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the `)` that I accidentally removed too much. Everything good now.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451929`
Commit: `af6b831faf38f21b209b3293d33ff8b31e76456d`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
