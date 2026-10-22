From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycuda: add maintainer and clean up
Date: Thu, 22 Oct 2026 21:40:51 +0000
Message-ID: <465047.c6351930107@nixpkgs.nixlore.dev>
In-Reply-To: <465047@nixpkgs.nixlore.dev>
References: <465047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047#issuecomment-6351930107
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465047 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `0d67e240a02aced0fea38e7b55e3ee7185bda0dc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- xpraWithNvenc

  ✅ 2 packages built:

- python313Packages.pycuda
- python314Packages.pycuda

---

xpraWithNvenc
<pre>warning: no files found matching &#x27;perf&#x27; under directory &#x27;tests&#x27;
warning: no files found matching &#x27;scripts&#x27; under directory &#x27;tests&#x27;
warning: no files found matching &#x27;unit&#x27; under directory &#x27;tests/unittests&#x27;
warning: no previously-included files matching &#x27;*~&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;#*&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.orig&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.bak&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.rej&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.pxi&#x27; found anywhere in distribution
no previously-included directories found matching &#x27;venv&#x27;
no previously-included directories found matching &#x27;cuda&#x27;
no previously-included directories found matching &#x27;dist&#x27;
no previously-included directories found matching &#x27;cache&#x27;
no previously-included directories found matching &#x27;opt&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: cannot find -lcuda: No such file or directory
collect2: error: ld returned 1 exit status
error: command &#x27;/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/gcc&#x27; failed with exit code 1

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
