From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Fri, 02 Oct 2026 06:25:32 +0000
Message-ID: <563623.c5946701058@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5946701058
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563623`
Commit: `cd0db87467707e46d87ffc0a47422d7a496d81c8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ghidra-extensions.gnudisassembler

  :white_check_mark: 14 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidralib
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools

---

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_linux_x86_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/build/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_linux_x86_64&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 5m 42s
3 actionable tasks: 3 executed</pre>
