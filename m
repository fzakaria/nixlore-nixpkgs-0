From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Wed, 27 Aug 2025 02:41:35 +0000
Message-ID: <437137.c3226550705@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3226550705
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437137 --package haskellPackages.llvm-tf --package haskellPackages.llvm-ffi --package llvmPackages_21.libc`
Commit: `579916d75d0551e572e9b76a7e53bca8e539666b`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- haskellPackages.llvm-ffi
- haskellPackages.llvm-ffi.doc (haskellPackages.llvm-ffi.doc.doc)
- haskellPackages.llvm-tf

  :white_check_mark: 1 package built:

- llvmPackages_21.libc

---

Error logs: `aarch64-linux`

haskellPackages.llvm-ffi
<pre>Using ld found on system at:
/nix/store/2l1l6mqqw15k7lnllaw1xj16g6vqhc10-binutils-wrapper-2.44/bin/ld.gold
No pkg-config found
Using runghc version 9.8.4 found on system at:
/nix/store/8j9ywlccihlhv2zsj2xk87c77wn5hjnz-ghc-9.8.4/bin/runghc-9.8.4
Using strip version 2.44 found on system at:
/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/strip
Using tar found on system at:
/nix/store/jm9xgbl41n47pik3rcrsfxdi3p1cgzmj-gnutar-1.35/bin/tar
No uhc found
Error: Setup: Missing dependency on a foreign library:
* Missing (or bad) C library: LLVM-21git
This problem can usually be solved by installing the system package that
provides this library (you may need the &quot;-dev&quot; version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.If the
library file does exist, it may contain errors that are caught by the C
compiler at the preprocessing stage. In this case you can re-run configure
with the verbosity flag -v3 to see the error messages.
</pre>
