From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_32: 2.32.4 -> 2.32.5
Date: Mon, 05 Jan 2026 15:17:54 +0000
Message-ID: <477176.c3710855856@nixpkgs.nixlore.dev>
In-Reply-To: <477176@nixpkgs.nixlore.dev>
References: <477176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477176#issuecomment-3710855856
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477176`
Commit: `dad8d3a09f0a898c5106cce1088aee49c78d7a18`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hydra
- hydra.doc

  :white_check_mark: 9 packages built:

- colmena
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nixVersions.latest (nixVersions.nix_2_32)
- nixVersions.latest.dev (nixVersions.nix_2_32.dev)
- nixVersions.latest.doc (nixVersions.nix_2_32.doc)
- nixVersions.latest.man (nixVersions.nix_2_32.man)

---

Error logs: `x86_64-linux`

hydra
<pre>      CPU Usage: 575%
    --&gt;  Result: FAILED  &lt;--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (32)
yath exited with 256

Summary of Failures:

1/2 perlcritic FAIL            4.45s   exit status 2
2/2 testsuite  FAIL           80.38s   (exit status 255 or signal 127 SIGinvalid)

Ok:                0
Fail:              2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
