From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: patch in absolute path to `which`
Date: Sun, 29 Mar 2026 15:50:27 +0000
Message-ID: <504728.c4150417152@nixpkgs.nixlore.dev>
In-Reply-To: <504728@nixpkgs.nixlore.dev>
References: <504728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504728#issuecomment-4150417152
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504728`
Commit: [`eb13f9e3e438645fc1a4c618f01356b895e78255`](https://github.com/NixOS/nixpkgs/commit/eb13f9e3e438645fc1a4c618f01356b895e78255) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb13f9e3e438645fc1a4c618f01356b895e78255..pull/504728/head))
Merge: [`1b408bae83525fb3457799870a6299fca9776090`](https://github.com/NixOS/nixpkgs/commit/1b408bae83525fb3457799870a6299fca9776090)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/23712730129

---
### `x86_64-linux`

  :x: 1 package failed to build:

- msolve

---

Error logs: `x86_64-linux`

msolve
<pre>./test/diff/diff_nonradical-radicalshape-no-square-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-no-square-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-shape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-shape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical_radicalshape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-16.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_quadratic-nonradical-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_radical-shape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_radical-shape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_realroot-extraction-exact-root.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_realroot1.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-chgvar.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-extract.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-swapvar.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
./test/diff/diff_test-lifting2.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
substitute(): ERROR: file &#x27;src/groebner/script.template.in&#x27; does not exist</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- msolve

---

Error logs: `aarch64-linux`

msolve
<pre>./test/diff/diff_nonradical-radicalshape-no-square-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-no-square-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-shape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-shape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical_radicalshape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-16.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_one-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_quadratic-nonradical-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_radical-shape-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_radical-shape-qq.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_realroot-extraction-exact-root.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_realroot1.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-chgvar.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-extract.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0-swapvar.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_reals-dim0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
./test/diff/diff_test-lifting2.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash&quot;
substitute(): ERROR: file &#x27;src/groebner/script.template.in&#x27; does not exist</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- msolve

---

Error logs: `x86_64-darwin`

msolve
<pre>./test/diff/diff_f4sat-byone-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-no-square-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/simple_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/elim_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/hypersurface_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/simple_char65521.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/param_and_reals_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/param_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/elim2_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/param_simple.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/grevlex_lm_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/empty_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/grevlex_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/reals_dim0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/reals_dim0_prec256.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/saturate_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./doc/examples/param_char65521.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash&quot;
./autogen.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/sh&quot;
./src/neogb/test-driver: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/sh&quot;
substitute(): ERROR: file &#x27;src/groebner/script.template.in&#x27; does not exist</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- msolve

---

Error logs: `aarch64-darwin`

msolve
<pre>./test/diff/diff_f4sat-byone-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./test/diff/diff_nonradical-radicalshape-no-square-31.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/simple_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/elim_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/hypersurface_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/simple_char65521.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/param_and_reals_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/param_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/elim2_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/param_simple.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/grevlex_lm_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/empty_char0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/grevlex_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/reals_dim0.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/reals_dim0_prec256.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/saturate_char1073741827.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./doc/examples/param_char65521.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash&quot;
./autogen.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/sh&quot;
./src/neogb/test-driver: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/sh&quot;
substitute(): ERROR: file &#x27;src/groebner/script.template.in&#x27; does not exist</pre>
