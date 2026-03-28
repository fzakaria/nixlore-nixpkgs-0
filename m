From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.5.0 -> 4.6.0
Date: Sat, 28 Mar 2026 12:11:06 +0000
Message-ID: <504328.c4147966720@nixpkgs.nixlore.dev>
In-Reply-To: <504328@nixpkgs.nixlore.dev>
References: <504328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504328#issuecomment-4147966720
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504328`
Commit: [`b4113461331edbdef89fc8b591deb354385c0a90`](https://github.com/NixOS/nixpkgs/commit/b4113461331edbdef89fc8b591deb354385c0a90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4113461331edbdef89fc8b591deb354385c0a90..pull/504328/head))
Merge: [`7180e9c692da8502d875b604e03a76e160f6bec9`](https://github.com/NixOS/nixpkgs/commit/7180e9c692da8502d875b604e03a76e160f6bec9)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/23683813712

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 25 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---

Error logs: `x86_64-darwin`

kitty
<pre>(
	0   CoreFoundation                      0x00007ff80847ac82 __exceptionPreprocess + 242
	1   libobjc.A.dylib                     0x00007ff807f4612d objc_exception_throw + 62
	2   CoreFoundation                      0x00007ff80839585a -[__NSPlaceholderArray initWithObjects:count:] + 488
	3   CoreFoundation                      0x00007ff8083e93dc +[NSArray arrayWithObjects:count:] + 40
	4   AppKit                              0x00007ff80beb3ed1 +[NSFilePromiseReceiver readableDraggedTypes] + 136
	5   glfw-cocoa.so                       0x000000010bcf0109 -[GLFWContentView initWithGlfwWindow:] + 713
	6   dictation_probe                     0x000000010050c824 main + 308
	7   dyld                                0x000000020066b530 start + 3056
)
libc++abi: terminating due to uncaught exception of type NSException

----------------------------------------------------------------------
Ran 161 tests in 102.182s

FAILED (failures=1, skipped=4)
All Go tests succeeded, ran in 104.8 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 25 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---

Error logs: `aarch64-darwin`

kitty
<pre>(
	0   CoreFoundation                      0x000000019e98fa30 __exceptionPreprocess + 176
	1   libobjc.A.dylib                     0x000000019e452b90 objc_exception_throw + 88
	2   CoreFoundation                      0x000000019e8a6130 -[__NSPlaceholderArray initWithObjects:count:] + 620
	3   CoreFoundation                      0x000000019e8f9770 +[NSArray arrayWithObjects:count:] + 40
	4   AppKit                              0x00000001a28f9784 +[NSFilePromiseReceiver readableDraggedTypes] + 128
	5   glfw-cocoa.so                       0x000000010406ebf8 -[GLFWContentView initWithGlfwWindow:] + 648
	6   dictation_probe                     0x0000000100dbf7e4 main + 288
	7   dyld                                0x000000019e492b98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException

----------------------------------------------------------------------
Ran 161 tests in 20.657s

FAILED (failures=1, skipped=4)
All Go tests succeeded, ran in 21.8 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
