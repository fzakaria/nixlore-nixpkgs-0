From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Tue, 17 Mar 2026 14:31:42 +0000
Message-ID: <481765.c4075422833@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4075422833
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481765 -p gnulib -p gnutls -p findutils -p coreutils -p gss`
Commit: [`d741122ccb8a270b5d8a5041d757a57fddbe42ed`](https://github.com/NixOS/nixpkgs/commit/d741122ccb8a270b5d8a5041d757a57fddbe42ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d741122ccb8a270b5d8a5041d757a57fddbe42ed..pull/481765/head))
Merge: [`8b4e7c5bae464e11c267bd3d17c42930c723ca5c`](https://github.com/NixOS/nixpkgs/commit/8b4e7c5bae464e11c267bd3d17c42930c723ca5c)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/22640544198

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gss

  :white_check_mark: 12 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)

---

Error logs: `x86_64-linux`

gss
<pre>  m4/vararrays.m4
  m4/version-etc.m4
  m4/warn-on-use.m4
  m4/warnings.m4
  m4/wint_t.m4
  m4/zzgnulib.m4
  lib/_Noreturn.h -&gt; tests/_Noreturn.h
  lib/arg-nonnull.h -&gt; tests/arg-nonnull.h
  lib/c++defs.h -&gt; tests/c++defs.h
  lib/dummy.c -&gt; tests/dummy.c
  lib/warn-on-use.h -&gt; tests/warn-on-use.h
  top/GNUmakefile
  top/README-release
  top/maint.mk
Creating directory ./src/gl/tests
Copying file GNUmakefile
2 out of 5 hunks FAILED -- saving rejects to file /build/glLDDUnh/README-release.rej
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** patch file src/gl/top/README-release.diff didn&#x27;t apply cleanly
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** Stop.
./autogen.sh: gnulib-tool failed</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gss

  :white_check_mark: 12 packages built:

- coreutils
- coreutils.debug (coreutils.debug.debug, coreutils.debug.info)
- coreutils.info (coreutils.info.debug, coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)

---

Error logs: `aarch64-linux`

gss
<pre>  m4/vararrays.m4
  m4/version-etc.m4
  m4/warn-on-use.m4
  m4/warnings.m4
  m4/wint_t.m4
  m4/zzgnulib.m4
  lib/_Noreturn.h -&gt; tests/_Noreturn.h
  lib/arg-nonnull.h -&gt; tests/arg-nonnull.h
  lib/c++defs.h -&gt; tests/c++defs.h
  lib/dummy.c -&gt; tests/dummy.c
  lib/warn-on-use.h -&gt; tests/warn-on-use.h
  top/GNUmakefile
  top/README-release
  top/maint.mk
Creating directory ./src/gl/tests
Copying file GNUmakefile
2 out of 5 hunks FAILED -- saving rejects to file /build/gljs9dcc/README-release.rej
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** patch file src/gl/top/README-release.diff didn&#x27;t apply cleanly
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** Stop.
./autogen.sh: gnulib-tool failed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gss

  :white_check_mark: 11 packages built:

- coreutils
- coreutils.info (coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)

---

Error logs: `x86_64-darwin`

gss
<pre>  m4/vararrays.m4
  m4/version-etc.m4
  m4/warn-on-use.m4
  m4/warnings.m4
  m4/wint_t.m4
  m4/zzgnulib.m4
  lib/_Noreturn.h -&gt; tests/_Noreturn.h
  lib/arg-nonnull.h -&gt; tests/arg-nonnull.h
  lib/c++defs.h -&gt; tests/c++defs.h
  lib/dummy.c -&gt; tests/dummy.c
  lib/warn-on-use.h -&gt; tests/warn-on-use.h
  top/GNUmakefile
  top/README-release
  top/maint.mk
Creating directory ./src/gl/tests
Copying file GNUmakefile
2 out of 5 hunks FAILED -- saving rejects to file /nix/build/nix-3776-1318717810/gl2rGcRu/README-release.rej
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** patch file src/gl/top/README-release.diff didn&#x27;t apply cleanly
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** Stop.
./autogen.sh: gnulib-tool failed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gss

  :white_check_mark: 11 packages built:

- coreutils
- coreutils.info (coreutils.info.info)
- findutils
- findutils.info (findutils.info.info, findutils.info.locate)
- findutils.locate (findutils.locate.info, findutils.locate.locate)
- gnulib
- gnutls
- gnutls.bin (gnutls.bin.bin, gnutls.bin.dev, gnutls.bin.devdoc, gnutls.bin.man)
- gnutls.dev (gnutls.dev.bin, gnutls.dev.dev, gnutls.dev.devdoc, gnutls.dev.man)
- gnutls.devdoc (gnutls.devdoc.bin, gnutls.devdoc.dev, gnutls.devdoc.devdoc, gnutls.devdoc.man)
- gnutls.man (gnutls.man.bin, gnutls.man.dev, gnutls.man.devdoc, gnutls.man.man)

---

Error logs: `aarch64-darwin`

gss
<pre>  m4/vararrays.m4
  m4/version-etc.m4
  m4/warn-on-use.m4
  m4/warnings.m4
  m4/wint_t.m4
  m4/zzgnulib.m4
  lib/_Noreturn.h -&gt; tests/_Noreturn.h
  lib/arg-nonnull.h -&gt; tests/arg-nonnull.h
  lib/c++defs.h -&gt; tests/c++defs.h
  lib/dummy.c -&gt; tests/dummy.c
  lib/warn-on-use.h -&gt; tests/warn-on-use.h
  top/GNUmakefile
  top/README-release
  top/maint.mk
Creating directory ./src/gl/tests
Copying file GNUmakefile
2 out of 5 hunks FAILED -- saving rejects to file /nix/build/nix-34321-1294189468/glAbThLT/README-release.rej
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** patch file src/gl/top/README-release.diff didn&#x27;t apply cleanly
/nix/store/hwsyv6h6ib9fi4jscch1aaxvw1j7syrv-gnulib-b5fe5ee/gnulib-tool.sh: *** Stop.
./autogen.sh: gnulib-tool failed</pre>
