From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Switch Cygwin over to GCC NG
Date: Fri, 21 Aug 2026 18:49:49 +0000
Message-ID: <552087.c5373951683@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087#issuecomment-5373951683
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552087`
Commit: `978e227e218736ba0ec97abe1e963c00865c00f2`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- gccNGPackages.gfortran (gccNGPackages_15.gfortran)
- gccNGPackages.libgfortran (gccNGPackages_15.libgfortran)
- gccNGPackages.libstdcxx-no-libc (gccNGPackages_15.libstdcxx-no-libc)

  :white_check_mark: 22 packages built:

- extra-container
- gccNGPackages.gcc (gccNGPackages_15.gcc)
- gccNGPackages.gcc-unwrapped (gccNGPackages_15.gcc-unwrapped)
- gccNGPackages.gccNoLibgcc (gccNGPackages_15.gccNoLibgcc)
- gccNGPackages.gccWithLibatomic (gccNGPackages_15.gccWithLibatomic)
- gccNGPackages.gccWithLibc (gccNGPackages_15.gccWithLibc)
- gccNGPackages.gccWithLibcAndBasicLibgcc (gccNGPackages_15.gccWithLibcAndBasicLibgcc)
- gccNGPackages.gccWithLibgcc (gccNGPackages.gccWithLibgccNoCxx, gccNGPackages_15.gccWithLibgcc, gccNGPackages_15.gccWithLibgccNoCxx)
- gccNGPackages.gccWithLibssp (gccNGPackages_15.gccWithLibssp)
- gccNGPackages.gfortran-unwrapped (gccNGPackages_15.gfortran-unwrapped)
- gccNGPackages.gfortranNoLibgfortran (gccNGPackages_15.gfortranNoLibgfortran)
- gccNGPackages.libatomic (gccNGPackages_15.libatomic)
- gccNGPackages.libgcc (gccNGPackages.libgcc-libc, gccNGPackages_15.libgcc, gccNGPackages_15.libgcc-libc)
- gccNGPackages.libgcc-no-libc (gccNGPackages_15.libgcc-no-libc)
- gccNGPackages.libgomp (gccNGPackages_15.libgomp)
- gccNGPackages.libsanitizer (gccNGPackages_15.libsanitizer)
- gccNGPackages.libssp (gccNGPackages_15.libssp)
- gccNGPackages.libstdcxx (gccNGPackages_15.libstdcxx)
- gccNGPackages.stdenv (gccNGPackages_15.stdenv)
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---

gccNGPackages.libgfortran
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/6b75ff0llvr4z03wzs42cinwflnp4l1h-gcc-15.3.0.tar.xz
source root is gcc-15.3.0
setting SOURCE_DATE_EPOCH to timestamp 1781246212 of file &quot;gcc-15.3.0/MD5SUMS&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/lmfadb6xdp87clca05wa1f8b7nr6162g-force-regular-dirs.patch
patching file libgfortran/Makefile.am
applying patch /nix/store/9db1drc1a3r6xhnp7cb8pkgcgpz0wkg0-system-libbacktrace.patch
patching file libgfortran/Makefile.am
Hunk #1 FAILED at 48.
Hunk #2 succeeded at 74 (offset -24 lines).
1 out of 2 hunks FAILED -- saving rejects to file libgfortran/Makefile.am.rej
patching file libgfortran/configure.ac
patching file config/libbacktrace.m4</pre>

gccNGPackages.libstdcxx-no-libc
<pre>checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID &#x27;1000&#x27; is supported by ustar format... yes
checking whether GID &#x27;100&#x27; is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for aarch64-unknown-linux-gnu-gcc... gcc
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... unsupported
checking whether gcc understands -c and -o together... yes
checking whether we are using the GNU C++ compiler... yes
checking whether gcc -shared-libgcc -nostdinc++ -D_GLIBCXX_INCLUDE_NEXT_C_HEADERS accepts -g... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... unknown
checking for _LARGE_FILES value needed for large files... unknown
checking how to run the C preprocessor... /lib/cpp
configure: error: in `/build/build&#x27;:
configure: error: C preprocessor &quot;/lib/cpp&quot; fails sanity check
See `config.log&#x27; for more details</pre>
