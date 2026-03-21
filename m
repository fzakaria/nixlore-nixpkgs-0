From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.46.1 -> 0.46.2
Date: Sat, 21 Mar 2026 19:51:45 +0000
Message-ID: <501885.c4104169254@nixpkgs.nixlore.dev>
In-Reply-To: <501885@nixpkgs.nixlore.dev>
References: <501885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501885#issuecomment-4104169254
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501885`
Commit: [`54b9582d13af461680f6d6fdae4ee138dfd60d23`](https://github.com/NixOS/nixpkgs/commit/54b9582d13af461680f6d6fdae4ee138dfd60d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54b9582d13af461680f6d6fdae4ee138dfd60d23..pull/501885/head))
Merge: [`b8c9cf4a3bad3f9e121997e7bd129449f5049c22`](https://github.com/NixOS/nixpkgs/commit/b8c9cf4a3bad3f9e121997e7bd129449f5049c22)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23387313212

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---

Error logs: `aarch64-darwin`

kitty
<pre>(
	0   CoreFoundation                      0x000000019b037a30 __exceptionPreprocess + 176
	1   libobjc.A.dylib                     0x000000019aafab90 objc_exception_throw + 88
	2   CoreFoundation                      0x000000019af4e130 -[__NSPlaceholderArray initWithObjects:count:] + 620
	3   CoreFoundation                      0x000000019afa1770 +[NSArray arrayWithObjects:count:] + 40
	4   AppKit                              0x000000019efa1784 +[NSFilePromiseReceiver readableDraggedTypes] + 128
	5   glfw-cocoa.so                       0x0000000105b86a44 -[GLFWContentView initWithGlfwWindow:] + 648
	6   dictation_probe                     0x00000001028937e4 main + 288
	7   dyld                                0x000000019ab3ab98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException

----------------------------------------------------------------------
Ran 161 tests in 15.420s

FAILED (failures=1, skipped=4)
All Go tests succeeded, ran in 16.0 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
