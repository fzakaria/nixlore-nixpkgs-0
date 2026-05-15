From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.3.4 -> 0.3.6
Date: Fri, 15 May 2026 20:37:42 +0000
Message-ID: <520289.c4463394389@nixpkgs.nixlore.dev>
In-Reply-To: <520289@nixpkgs.nixlore.dev>
References: <520289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520289#issuecomment-4463394389
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see, those failures seem to be due to failing to build lix itself, I don't think we need to investigate them further.

```
 56/139 installcheck - lix:functional-nix-shell-basic                               FAIL             4.02s   exit status 1
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_BUILD_ROOT=/nix/var/nix/builds/1jsws385ffvaaxk76712g14n2j/source/build MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=194 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /nix/store/z3wzfmwicxlckdirwk6p4y28vz8bpv7z-python3-3.13.12-env/bin/python3 /nix/var/nix/builds/1jsws385ffvaaxk76712g14n2j/source/meson/run-test.py nix-shell/basic.sh
```
