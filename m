From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Sat, 30 Aug 2025 13:41:11 +0000
Message-ID: <437584.c3239273972@nixpkgs.nixlore.dev>
In-Reply-To: <437584@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#issuecomment-3239273972
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the test results you asked for, @Mic92.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437584 --package nixVersions.nix_2_29.tests --package nixVersions.nix_2_31.tests --package nixVersions.nix_2_30.tests --package nixVersions.nix_2_28.tests`
Commit: `42e6ff4333af70e7385820837a8fac96833c24e8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nixVersions.nix_2_28.tests.nixStatic
- nixVersions.nix_2_28.tests.nixStatic.dev (nixVersions.nix_2_28.tests.nixStatic.dev.dev, nixVersions.nix_2_28.tests.nixStatic.dev.doc, nixVersions.nix_2_28.tests.nixStatic.dev.man)
- nixVersions.nix_2_28.tests.nixStatic.doc (nixVersions.nix_2_28.tests.nixStatic.doc.dev, nixVersions.nix_2_28.tests.nixStatic.doc.doc, nixVersions.nix_2_28.tests.nixStatic.doc.man)
- nixVersions.nix_2_28.tests.nixStatic.man (nixVersions.nix_2_28.tests.nixStatic.man.dev, nixVersions.nix_2_28.tests.nixStatic.man.doc, nixVersions.nix_2_28.tests.nixStatic.man.man)

  :white_check_mark: 43 packages built:

- nixVersions.nix_2_28.tests.misc
- nixVersions.nix_2_28.tests.nixi686
- nixVersions.nix_2_28.tests.nixi686.debug (nixVersions.nix_2_28.tests.nixi686.debug.debug, nixVersions.nix_2_28.tests.nixi686.debug.dev, nixVersions.nix_2_28.tests.nixi686.debug.doc, nixVersions.nix_2_28.tests.nixi686.debug.man)
- nixVersions.nix_2_28.tests.nixi686.dev (nixVersions.nix_2_28.tests.nixi686.dev.debug, nixVersions.nix_2_28.tests.nixi686.dev.dev, nixVersions.nix_2_28.tests.nixi686.dev.doc, nixVersions.nix_2_28.tests.nixi686.dev.man)
- nixVersions.nix_2_28.tests.nixi686.doc (nixVersions.nix_2_28.tests.nixi686.doc.debug, nixVersions.nix_2_28.tests.nixi686.doc.dev, nixVersions.nix_2_28.tests.nixi686.doc.doc, nixVersions.nix_2_28.tests.nixi686.doc.man)
- nixVersions.nix_2_28.tests.nixi686.man (nixVersions.nix_2_28.tests.nixi686.man.debug, nixVersions.nix_2_28.tests.nixi686.man.dev, nixVersions.nix_2_28.tests.nixi686.man.doc, nixVersions.nix_2_28.tests.nixi686.man.man)
- nixVersions.nix_2_28.tests.nixpkgs-lib
- nixVersions.nix_2_28.tests.simpleUefiSystemdBoot
- nixVersions.nix_2_28.tests.srcVersion
- nixVersions.nix_2_28.tests.upgrade
- nixVersions.nix_2_29.tests.nixStatic
- nixVersions.nix_2_29.tests.nixStatic.dev (nixVersions.nix_2_29.tests.nixStatic.dev.dev, nixVersions.nix_2_29.tests.nixStatic.dev.doc, nixVersions.nix_2_29.tests.nixStatic.dev.man)
- nixVersions.nix_2_29.tests.nixStatic.doc (nixVersions.nix_2_29.tests.nixStatic.doc.dev, nixVersions.nix_2_29.tests.nixStatic.doc.doc, nixVersions.nix_2_29.tests.nixStatic.doc.man)
- nixVersions.nix_2_29.tests.nixStatic.man (nixVersions.nix_2_29.tests.nixStatic.man.dev, nixVersions.nix_2_29.tests.nixStatic.man.doc, nixVersions.nix_2_29.tests.nixStatic.man.man)
- nixVersions.nix_2_29.tests.nixi686
- nixVersions.nix_2_29.tests.nixi686.dev (nixVersions.nix_2_29.tests.nixi686.dev.dev, nixVersions.nix_2_29.tests.nixi686.dev.doc, nixVersions.nix_2_29.tests.nixi686.dev.man)
- nixVersions.nix_2_29.tests.nixi686.doc (nixVersions.nix_2_29.tests.nixi686.doc.dev, nixVersions.nix_2_29.tests.nixi686.doc.doc, nixVersions.nix_2_29.tests.nixi686.doc.man)
- nixVersions.nix_2_29.tests.nixi686.man (nixVersions.nix_2_29.tests.nixi686.man.dev, nixVersions.nix_2_29.tests.nixi686.man.doc, nixVersions.nix_2_29.tests.nixi686.man.man)
- nixVersions.nix_2_29.tests.nixpkgs-lib
- nixVersions.nix_2_29.tests.pkg-config
- nixVersions.nix_2_29.tests.srcVersion
- nixVersions.nix_2_30.tests.nixStatic
- nixVersions.nix_2_30.tests.nixStatic.dev (nixVersions.nix_2_30.tests.nixStatic.dev.dev, nixVersions.nix_2_30.tests.nixStatic.dev.doc, nixVersions.nix_2_30.tests.nixStatic.dev.man)
- nixVersions.nix_2_30.tests.nixStatic.doc (nixVersions.nix_2_30.tests.nixStatic.doc.dev, nixVersions.nix_2_30.tests.nixStatic.doc.doc, nixVersions.nix_2_30.tests.nixStatic.doc.man)
- nixVersions.nix_2_30.tests.nixStatic.man (nixVersions.nix_2_30.tests.nixStatic.man.dev, nixVersions.nix_2_30.tests.nixStatic.man.doc, nixVersions.nix_2_30.tests.nixStatic.man.man)
- nixVersions.nix_2_30.tests.nixi686
- nixVersions.nix_2_30.tests.nixi686.dev (nixVersions.nix_2_30.tests.nixi686.dev.dev, nixVersions.nix_2_30.tests.nixi686.dev.doc, nixVersions.nix_2_30.tests.nixi686.dev.man)
- nixVersions.nix_2_30.tests.nixi686.doc (nixVersions.nix_2_30.tests.nixi686.doc.dev, nixVersions.nix_2_30.tests.nixi686.doc.doc, nixVersions.nix_2_30.tests.nixi686.doc.man)
- nixVersions.nix_2_30.tests.nixi686.man (nixVersions.nix_2_30.tests.nixi686.man.dev, nixVersions.nix_2_30.tests.nixi686.man.doc, nixVersions.nix_2_30.tests.nixi686.man.man)
- nixVersions.nix_2_30.tests.nixpkgs-lib
- nixVersions.nix_2_30.tests.pkg-config
- nixVersions.nix_2_30.tests.srcVersion
- nixVersions.nix_2_31.tests.nixStatic
- nixVersions.nix_2_31.tests.nixStatic.dev (nixVersions.nix_2_31.tests.nixStatic.dev.dev, nixVersions.nix_2_31.tests.nixStatic.dev.doc, nixVersions.nix_2_31.tests.nixStatic.dev.man)
- nixVersions.nix_2_31.tests.nixStatic.doc (nixVersions.nix_2_31.tests.nixStatic.doc.dev, nixVersions.nix_2_31.tests.nixStatic.doc.doc, nixVersions.nix_2_31.tests.nixStatic.doc.man)
- nixVersions.nix_2_31.tests.nixStatic.man (nixVersions.nix_2_31.tests.nixStatic.man.dev, nixVersions.nix_2_31.tests.nixStatic.man.doc, nixVersions.nix_2_31.tests.nixStatic.man.man)
- nixVersions.nix_2_31.tests.nixi686
- nixVersions.nix_2_31.tests.nixi686.dev (nixVersions.nix_2_31.tests.nixi686.dev.dev, nixVersions.nix_2_31.tests.nixi686.dev.doc, nixVersions.nix_2_31.tests.nixi686.dev.man)
- nixVersions.nix_2_31.tests.nixi686.doc (nixVersions.nix_2_31.tests.nixi686.doc.dev, nixVersions.nix_2_31.tests.nixi686.doc.doc, nixVersions.nix_2_31.tests.nixi686.doc.man)
- nixVersions.nix_2_31.tests.nixi686.man (nixVersions.nix_2_31.tests.nixi686.man.dev, nixVersions.nix_2_31.tests.nixi686.man.doc, nixVersions.nix_2_31.tests.nixi686.man.man)
- nixVersions.nix_2_31.tests.nixpkgs-lib
- nixVersions.nix_2_31.tests.pkg-config
- nixVersions.nix_2_31.tests.srcVersion

---

Error logs: `x86_64-linux`

nixVersions.nix_2_28.tests.nixStatic
<pre>shrinking /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-fetchers-tests
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
shrinking /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin/nix-flake-tests
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
checking for references to /build/ in /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4...
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patchelf: cannot find section &#x27;.dynamic&#x27;. The input file is most likely statically linked
patching script interpreter paths in /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/lib /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/libexec /nix/store/8fdgv8dg18dp234ygjkmqkgc7k8x6gb9-nix-static-x86_64-unknown-linux-musl-2.28.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
checking for references to /build/ in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev...
patching script interpreter paths in /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev
stripping (with command x86_64-unknown-linux-musl-strip and flags -S -p) in  /nix/store/pgq854gz74p9h3rvc3qb8jappwgl0na0-nix-static-x86_64-unknown-linux-musl-2.28.4-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc
checking for references to /build/ in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc...
patching script interpreter paths in /nix/store/gcsmf78dv521c2mh3lqv6y7gl6gbssjm-nix-static-x86_64-unknown-linux-musl-2.28.4-doc</pre>
