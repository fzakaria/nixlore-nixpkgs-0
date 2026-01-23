From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guix: 1.4.0-unstable-2025-06-24 -> 1.5.0
Date: Fri, 23 Jan 2026 23:47:27 +0000
Message-ID: <483127.c3793037523@nixpkgs.nixlore.dev>
In-Reply-To: <483127@nixpkgs.nixlore.dev>
References: <483127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483127#issuecomment-3793037523
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483127`
Commit: [`61c6ed24e51ede49498d69555e02fb6524fe77ed`](https://github.com/NixOS/nixpkgs/commit/61c6ed24e51ede49498d69555e02fb6524fe77ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61c6ed24e51ede49498d69555e02fb6524fe77ed..pull/483127/head))
Merge: [`8d877444d7712941e741a61c2bb345823c3286bb`](https://github.com/NixOS/nixpkgs/commit/8d877444d7712941e741a61c2bb345823c3286bb)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21304447730

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- guile-git
- guix

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- guile-git
- guix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- guile-git

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- guile-git

---

Error logs: `aarch64-darwin`

guile-git
<pre>PASS: tests/submodule.scm - submodule-add
PASS: tests/submodule.scm - lookup-submodule
PASS: tests/submodule.scm - submodule-update
PASS: tests/submodule.scm - submodule-update with options
make[2]: Leaving directory &#x27;/nix/build/nix-20217-2012025963/source&#x27;
make[1]: *** [Makefile:1160: check-TESTS] Error 2
make[1]: *** Waiting for unfinished jobs....
PASS: git_proxy_options
PASS: git_indexer_progress
PASS: git_remote_callbacks
PASS: git_fetch_options
PASS: git_checkout_options
PASS: git_clone_options
PASS: git_submodule_update_options
PASS: git_remote_head
PASS: git_describe_options
PASS: git_describe_format_options
PASS: git_diff_options
make[1]: Leaving directory &#x27;/nix/build/nix-20217-2012025963/source&#x27;
make: *** [Makefile:1373: check-am] Error 2</pre>
