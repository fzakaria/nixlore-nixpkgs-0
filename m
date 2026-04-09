From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: use `finalAttrs` pattern
Date: Thu, 09 Apr 2026 09:19:03 +0000
Message-ID: <508200.c4213033574@nixpkgs.nixlore.dev>
In-Reply-To: <508200@nixpkgs.nixlore.dev>
References: <508200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508200#issuecomment-4213033574
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508200`
Commit: [`a3bbcde2bb061a1a25a1eee9f182225c87e5c5d7`](https://github.com/NixOS/nixpkgs/commit/a3bbcde2bb061a1a25a1eee9f182225c87e5c5d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3bbcde2bb061a1a25a1eee9f182225c87e5c5d7..pull/508200/head))
Merge: [`55f9522ba8503ced6c33b2feadf96826ba476f21`](https://github.com/NixOS/nixpkgs/commit/55f9522ba8503ced6c33b2feadf96826ba476f21)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/24178506762

---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- ecapture
- edid-generator
- fzf-git-sh
- fzf-zsh-plugin
- getoptions
- gitstatus
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- linuxKernel.packages.linux_5_10.ecapture
- linuxKernel.packages.linux_5_15.ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_19.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)
- mise
- passExtensions.pass-tomb
- revolver
- tomb
- vscode-extensions.mkhl.direnv
- zsh
- zsh-histdb
- zsh-powerlevel10k
- zsh.doc
- zsh.info
- zsh.man
- zthrottle
- zunit

---
### `aarch64-linux`

  :white_check_mark: 38 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- ecapture
- edid-generator
- fzf-git-sh
- fzf-zsh-plugin
- getoptions
- gitstatus
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- linuxKernel.packages.linux_5_10.ecapture
- linuxKernel.packages.linux_5_15.ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxKernel.packages.linux_6_12.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_18.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_19.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- mise
- passExtensions.pass-tomb
- revolver
- tomb
- vscode-extensions.mkhl.direnv
- zsh
- zsh-histdb
- zsh-powerlevel10k
- zsh.doc
- zsh.info
- zsh.man
- zthrottle
- zunit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- getoptions
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 26 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fzf-git-sh
- fzf-zsh-plugin
- gitstatus
- idris2 (idris2Packages.idris2)
- idris2Packages.idris2Api
- idris2Packages.idris2Lsp
- idris2Packages.pack
- mise
- revolver
- vscode-extensions.mkhl.direnv
- zsh
- zsh-histdb
- zsh-powerlevel10k
- zsh.doc
- zsh.info
- zsh.man
- zthrottle
- zunit

---

Error logs: `x86_64-darwin`

getoptions
<pre>.................................................................

Finished in 17.76 seconds (user 6.64 seconds, sys 2.03 seconds)
65 examples, 0 failures

if type dash; then shellspec -s dash; fi
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: line 1: type: dash: not found
if type bash; then shellspec -s bash; fi
bash is /nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash
Running: /nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash [bash 5.3.9(1)-release]
.................................................................

Finished in 9.92 seconds (user 6.47 seconds, sys 1.97 seconds)
65 examples, 0 failures

if type ksh; then shellspec -s ksh; fi
ksh is /nix/store/wg58dv19s4bxnijl905f1rd12jmx3i2m-ksh-2020.0.0/bin/ksh
Shell inspection failed. This shell is not supported.
 (It is not a POSIX shell or basic functionality is defective).
make: *** [Makefile:34: test_in_various_shells] Error 1</pre>

kitty
<pre>(
	0   CoreFoundation                      0x00007ff8149aac82 __exceptionPreprocess + 242
	1   libobjc.A.dylib                     0x00007ff81447612d objc_exception_throw + 62
	2   CoreFoundation                      0x00007ff8148c585a -[__NSPlaceholderArray initWithObjects:count:] + 488
	3   CoreFoundation                      0x00007ff8149193dc +[NSArray arrayWithObjects:count:] + 40
	4   AppKit                              0x00007ff8183e3ed1 +[NSFilePromiseReceiver readableDraggedTypes] + 136
	5   glfw-cocoa.so                       0x000000010c02afb9 -[GLFWContentView initWithGlfwWindow:] + 713
	6   dictation_probe                     0x0000000100845814 main + 308
	7   dyld                                0x0000000200be6530 start + 3056
)
libc++abi: terminating due to uncaught exception of type NSException

----------------------------------------------------------------------
Ran 161 tests in 103.278s

FAILED (failures=1, skipped=4)
All Go tests succeeded, ran in 106.0 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- getoptions
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 26 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fzf-git-sh
- fzf-zsh-plugin
- gitstatus
- idris2 (idris2Packages.idris2)
- idris2Packages.idris2Api
- idris2Packages.idris2Lsp
- idris2Packages.pack
- mise
- revolver
- vscode-extensions.mkhl.direnv
- zsh
- zsh-histdb
- zsh-powerlevel10k
- zsh.doc
- zsh.info
- zsh.man
- zthrottle
- zunit

---

Error logs: `aarch64-darwin`

getoptions
<pre>.................................................................

Finished in 4.20 seconds (user 2.04 seconds, sys 0.69 seconds)
65 examples, 0 failures

if type dash; then shellspec -s dash; fi
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: line 1: type: dash: not found
if type bash; then shellspec -s bash; fi
bash is /nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash
Running: /nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash [bash 5.3.9(1)-release]
.................................................................

Finished in 7.31 seconds (user 2.04 seconds, sys 0.66 seconds)
65 examples, 0 failures

if type ksh; then shellspec -s ksh; fi
ksh is /nix/store/mb29vnlzmq52wicpwdl5cik54a4a0ixk-ksh-2020.0.0/bin/ksh
Shell inspection failed. This shell is not supported.
 (It is not a POSIX shell or basic functionality is defective).
make: *** [Makefile:34: test_in_various_shells] Error 1</pre>

kitty
<pre>(
	0   CoreFoundation                      0x000000018a92ba30 __exceptionPreprocess + 176
	1   libobjc.A.dylib                     0x000000018a3eeb90 objc_exception_throw + 88
	2   CoreFoundation                      0x000000018a842130 -[__NSPlaceholderArray initWithObjects:count:] + 620
	3   CoreFoundation                      0x000000018a895770 +[NSArray arrayWithObjects:count:] + 40
	4   AppKit                              0x000000018e895784 +[NSFilePromiseReceiver readableDraggedTypes] + 128
	5   glfw-cocoa.so                       0x0000000105beaa44 -[GLFWContentView initWithGlfwWindow:] + 648
	6   dictation_probe                     0x00000001028d37e4 main + 288
	7   dyld                                0x000000018a42eb98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException

----------------------------------------------------------------------
Ran 161 tests in 27.914s

FAILED (failures=1, skipped=4)
All Go tests succeeded, ran in 29.9 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
