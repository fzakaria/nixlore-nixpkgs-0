From: "PhilipTaronQ" <PhilipTaronQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-eval-jobs: 2.34.3 -> 2.35.0
Date: Thu, 16 Jul 2026 15:09:47 +0000
Message-ID: <542571.c4993490275@nixpkgs.nixlore.dev>
In-Reply-To: <542571@nixpkgs.nixlore.dev>
References: <542571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542571#issuecomment-4993490275
X-GitHub-Login: PhilipTaronQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542571`
Commit: `12814ca04809d0082b07bb5c1271c9f3563588bb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hydra

  :white_check_mark: 15 packages built:

- colmena
- lixPackageSets.git.nix-update
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review, lixPackageSets.stable.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.lix_2_94.nix-update
- lixPackageSets.lix_2_94.nixpkgs-review
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- nix-eval-jobs
- nix-fast-build
- nix-update
- nixpkgs-review
- nixpkgs-reviewFull

---

hydra
<pre>       CPU Time: 518.94 seconds (usr: 0.78s | sys: 0.08s | cusr: 370.75s | csys: 147.33s)
      CPU Usage: 203%
    --&gt;  Result: FAILED  &lt;--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (32)
yath exited with 256

Summary of Failures:

2/2 hydra-tests:testsuite    FAIL           254.75s   (exit status 255 or 0xff)

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
