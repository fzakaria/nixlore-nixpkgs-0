From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.matrix: skip ps-based pty tests on darwin
Date: Sun, 22 Nov 2026 02:36:56 +0000
Message-ID: <591285.c7073015481@nixpkgs.nixlore.dev>
In-Reply-To: <591285@nixpkgs.nixlore.dev>
References: <591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591285#issuecomment-7073015481
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also checked the PR and the packages depending on it on Linux. All builds are successful. This should also be helpful in the context of the discussion in #590396.

nixpkgs-review result:

* Tested on `x86_64-linux` with `nixpkgs-review pr 591285` against the current `master`.
* All 6 packages built successfully: `matrix`, `mosaic`, `console`, `console-eio`, `k7` and `nixtamal`.
* No build failures.

The PR only skips the tests that need `ps` on Darwin. On Linux, the tests and builds remain successful and unchanged.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591285`
Commit: `2127d70b251c3bbe8562d633eb5c8ea679cfa43e`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nixtamal
- ocamlPackages.console
- ocamlPackages.console-eio
- ocamlPackages.k7
- ocamlPackages.matrix
- ocamlPackages.mosaic

---

Note: This comment was created with the help of a translation tool.
