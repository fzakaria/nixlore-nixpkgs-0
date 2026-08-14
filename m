From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Switch Cygwin over to GCC NG
Date: Fri, 14 Aug 2026 17:20:38 +0000
Message-ID: <552087.c5296187830@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087#issuecomment-5296187830
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552087`
Commit: `d229c25fb2fdf6ed9d9494e9215134bffad12a50`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 9 packages failed to build:

- gccNGPackages.gcc (gccNGPackages_15.gcc)
- gccNGPackages.gfortran (gccNGPackages_15.gfortran)
- gccNGPackages.gfortran-unwrapped (gccNGPackages_15.gfortran-unwrapped)
- gccNGPackages.gfortranNoLibgfortran (gccNGPackages_15.gfortranNoLibgfortran)
- gccNGPackages.libgfortran (gccNGPackages_15.libgfortran)
- gccNGPackages.libsanitizer (gccNGPackages_15.libsanitizer)
- gccNGPackages.libstdcxx (gccNGPackages_15.libstdcxx)
- gccNGPackages.libstdcxx-no-libc (gccNGPackages_15.libstdcxx-no-libc)
- gccNGPackages.stdenv (gccNGPackages_15.stdenv)

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests
