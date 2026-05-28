From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Thu, 28 May 2026 19:04:32 +0000
Message-ID: <525313.c4567340094@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-4567340094
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525313`
Commit: `30fa80ccbead54477f331ff7879e083a68f06916`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- ghidra-extensions.gnudisassembler

  :white_check_mark: 11 packages built:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

---

ghidra-extensions.gnudisassembler
<pre>
&gt; Task :buildBinutils_mac_arm_64 FAILED

FAILURE: Build failed with an exception.

* Where:
Script &#x27;/nix/var/nix/builds/nix-75766-2814954482/GnuDisassembler/buildGdis.gradle&#x27; line: 131

* What went wrong:
Execution failed for task &#x27;:buildBinutils_mac_arm_64&#x27;.
&gt; Process &#x27;command &#x27;make&#x27;&#x27; finished with non-zero exit value 2

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights.
&gt; Get more help at https://help.gradle.org.

BUILD FAILED in 3m 29s
3 actionable tasks: 3 executed</pre>
