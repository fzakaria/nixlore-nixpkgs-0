From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: handle spaces in mount paths
Date: Wed, 18 Feb 2026 11:34:49 +0000
Message-ID: <491739.c3920310814@nixpkgs.nixlore.dev>
In-Reply-To: <491739@nixpkgs.nixlore.dev>
References: <491739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491739#issuecomment-3920310814
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `289756a95e9cb7809a1aecf8ad6db95c97e752ab`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

I have additionally manually built `nixos-install-tools`, `tests.nixos-functions.nixos-test` (the two that were skipped by `nixpkgs-review`) and `nixos-install-tools.passthru.tests` (per the PR template).
