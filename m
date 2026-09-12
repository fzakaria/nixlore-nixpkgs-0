From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 18:18:48 +0000
Message-ID: <562447.c5647787595@nixpkgs.nixlore.dev>
In-Reply-To: <562447@nixpkgs.nixlore.dev>
References: <562447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562447#issuecomment-5647787595
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562447 --package llvmPackages_21.llvm --package llvmPackages_18.llvm --package llvmPackages_22.llvm --package llvmPackages_19.llvm --package llvmPackages_20.llvm`
Commit: `b6202d949b851715b79882db1d55adb252a3f7fb`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- llvmPackages_22.llvm

  :white_check_mark: 4 packages built:

- llvmPackages_18.llvm
- llvmPackages_19.llvm
- llvmPackages_20.llvm
- llvmPackages_21.llvm

---

llvmPackages_22.llvm
<pre>PASS: lit :: shtest-timeout.py (62340 of 62343)
PASS: lit :: shtest-shell.py (62341 of 62343)
PASS: lit :: verbosity.py (62342 of 62343)
PASS: lit :: shtest-define.py (62343 of 62343)
********************
Failed Tests (1):
  LLVM-Unit :: TargetParser/./TargetParserTests/HostTest/getMacOSHostVersion

Testing Time: 503.45s

Total Discovered Tests: 72582
  Skipped          :    35 (0.05%)
  Unsupported      :  2710 (3.73%)
  Passed           : 69635 (95.94%)
  Expectedly Failed:   201 (0.28%)
  Failed           :     1 (0.00%)
FAILED: [code=1] CMakeFiles/check-all /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/CMakeFiles/check-all
cd /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build &amp;&amp; /nix/store/cpvbfaxan78pc44pvf6y73mqsa4smrab-python3-3.13.15-env/bin/python3.13 /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/./bin/llvm-lit --verbose -j10 --param polly_site_config=/nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/tools/polly/test/Unit/lit.site.cfg /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/utils/mlgo-utils /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/tools/polly/test /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/utils/lit /nix/var/nix/builds/nix-74482-1549334333/llvm-src-22.1.8/llvm/build/test
ninja: build stopped: subcommand failed.</pre>
