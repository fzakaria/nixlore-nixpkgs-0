From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren, wren-cli: init at 0.4.0
Date: Sat, 03 Jan 2026 13:34:39 +0000
Message-ID: <476592.c3707059745@nixpkgs.nixlore.dev>
In-Reply-To: <476592@nixpkgs.nixlore.dev>
References: <476592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476592#issuecomment-3707059745
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476592`
Commit: [`31aea809b868164a0013d3766c547fb673c3e595`](https://github.com/NixOS/nixpkgs/commit/31aea809b868164a0013d3766c547fb673c3e595) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31aea809b868164a0013d3766c547fb673c3e595..pull/476592/head))
Merge: [`019ec9a76dc660bcda2b4fd8143e9aab5d7d972c`](https://github.com/NixOS/nixpkgs/commit/019ec9a76dc660bcda2b4fd8143e9aab5d7d972c)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/20677892258

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- wren
- wren-cli
- wren.dev

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- wren
- wren-cli
- wren.dev

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wren-cli

  :white_check_mark: 2 packages built:

- wren
- wren.dev

---

Error logs: `x86_64-darwin`

wren-cli
<pre>

(bin/wren_cli) Passed: 0 Failed: 91 Skipped: 3
FAIL: example/mandelbrot.wren
      Unexpected output on stderr:
      dyld[11528]: Library not loaded: @rpath/libwren.dylib
      Unexpected output on stderr:
        Referenced from: &lt;3B490C90-C311-3897-A39D-12F0ABE3514F&gt; /nix/build/nix-8608-2964021280/source/bin/wren_cli
      Unexpected output on stderr:
        Reason: no LC_RPATH&#x27;s found
      Expected return code 0 and got -6. Stderr:
      dyld[11528]: Library not loaded: @rpath/libwren.dylib
        Referenced from: &lt;3B490C90-C311-3897-A39D-12F0ABE3514F&gt; /nix/build/nix-8608-2964021280/source/bin/wren_cli
        Reason: no LC_RPATH&#x27;s found

0 tests passed. 92 tests failed.
Skipped 3 tests: </pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wren-cli

  :white_check_mark: 2 packages built:

- wren
- wren.dev

---

Error logs: `aarch64-darwin`

wren-cli
<pre>

(bin/wren_cli) Passed: 0 Failed: 91 Skipped: 3
FAIL: example/mandelbrot.wren
      Unexpected output on stderr:
      dyld[14942]: Library not loaded: @rpath/libwren.dylib
      Unexpected output on stderr:
        Referenced from: &lt;9A17F5BA-F9C2-35CB-9EB3-87C8C412A6B8&gt; /nix/build/nix-13142-2050402362/source/bin/wren_cli
      Unexpected output on stderr:
        Reason: no LC_RPATH&#x27;s found
      Expected return code 0 and got -6. Stderr:
      dyld[14942]: Library not loaded: @rpath/libwren.dylib
        Referenced from: &lt;9A17F5BA-F9C2-35CB-9EB3-87C8C412A6B8&gt; /nix/build/nix-13142-2050402362/source/bin/wren_cli
        Reason: no LC_RPATH&#x27;s found

0 tests passed. 92 tests failed.
Skipped 3 tests: </pre>
