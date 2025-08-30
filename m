From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Sat, 30 Aug 2025 18:47:18 +0000
Message-ID: <436779.c3239453748@nixpkgs.nixlore.dev>
In-Reply-To: <436779@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#issuecomment-3239453748
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436779`
Commit: `5251d72abc29d369bfc8d4992e5d57046d7dbf8a`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- coqPackages.coquelicot
- coqPackages.interval

  :white_check_mark: 39 packages built:

- coqPackages.QuickChick
- coqPackages.autosubst
- coqPackages.coq-elpi (rocqPackages.rocq-elpi)
- coqPackages.coqeal
- coqPackages.deriving
- coqPackages.extructures
- coqPackages.fcsl-pcm
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.graph-theory
- coqPackages.hierarchy-builder (rocqPackages.hierarchy-builder)
- coqPackages.jasmin
- coqPackages.mathcomp
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-analysis-stdlib
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-boot
- coqPackages.mathcomp-character
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-experimental-reals
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-finmap
- coqPackages.mathcomp-order
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-reals
- coqPackages.mathcomp-reals-stdlib
- coqPackages.mathcomp-solvable
- coqPackages.mathcomp-ssreflect
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.reglang
- coqPackages.ssprove
- ocamlPackages.elpi

---

Error logs: `aarch64-darwin`

coqPackages.coquelicot
<pre>checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
configure: building remake...
remake.cpp:2662:16: warning: 'tempnam' is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead. [-Wdeprecated-declarations]
 2662 |         socket_name = tempnam(NULL, "rmk-");
      |                       ^
/nix/store/7jphm2f6rg034wdlm76mn4hifz3knzrw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:302:1: note: 'tempnam' has been explicitly marked deprecated here
  302 | __deprecated_msg("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tempnam(3), it is highly recommended that you use mkstemp(3) instead.")
      | ^
/nix/store/7jphm2f6rg034wdlm76mn4hifz3knzrw-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:200:48: note: expanded from macro '__deprecated_msg'
  200 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
configure: creating ./config.status
config.status: creating Remakefile
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Failed to create server: Operation not permitted</pre>
