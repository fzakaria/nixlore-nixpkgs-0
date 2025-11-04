From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccNGPackages.libbacktrace: fix tests on darwin
Date: Tue, 04 Nov 2025 06:50:18 +0000
Message-ID: <458007.c3484148178@nixpkgs.nixlore.dev>
In-Reply-To: <458007@nixpkgs.nixlore.dev>
References: <458007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458007#issuecomment-3484148178
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458007`
Commit: `3d8133c572d44075b5cf385bf11dc5f8bbeece55`

---
### `aarch64-darwin`

  :x: 38 packages failed to build:

- gccNGPackages_15.gcc
- gccNGPackages_15.gcc-unwrapped
- gccNGPackages_15.gcc-unwrapped.info
- gccNGPackages_15.gcc-unwrapped.man
- gccNGPackages_15.gcc.info
- gccNGPackages_15.gcc.man
- gccNGPackages_15.gccNoLibgcc
- gccNGPackages_15.gccNoLibgcc.info
- gccNGPackages_15.gccNoLibgcc.man
- gccNGPackages_15.gccWithLibatomic
- gccNGPackages_15.gccWithLibatomic.info
- gccNGPackages_15.gccWithLibatomic.man
- gccNGPackages_15.gccWithLibc
- gccNGPackages_15.gccWithLibc.info
- gccNGPackages_15.gccWithLibc.man
- gccNGPackages_15.gccWithLibssp
- gccNGPackages_15.gccWithLibssp.info
- gccNGPackages_15.gccWithLibssp.man
- gccNGPackages_15.gfortran
- gccNGPackages_15.gfortran-unwrapped
- gccNGPackages_15.gfortran-unwrapped.info
- gccNGPackages_15.gfortran-unwrapped.man
- gccNGPackages_15.gfortran.info
- gccNGPackages_15.gfortran.man
- gccNGPackages_15.gfortranNoLibgfortran
- gccNGPackages_15.gfortranNoLibgfortran.info
- gccNGPackages_15.gfortranNoLibgfortran.man
- gccNGPackages_15.libatomic
- gccNGPackages_15.libgcc
- gccNGPackages_15.libgcc.dev
- gccNGPackages_15.libgfortran
- gccNGPackages_15.libgfortran.dev
- gccNGPackages_15.libsanitizer
- gccNGPackages_15.libssp
- gccNGPackages_15.libssp.dev
- gccNGPackages_15.libstdcxx
- gccNGPackages_15.libstdcxx.dev
- gccNGPackages_15.stdenv

  :white_check_mark: 2 packages built:

- gccNGPackages_15.libbacktrace
- gccNGPackages_15.libbacktrace.dev

---

Error logs: `aarch64-darwin`

gccNGPackages_15.gcc-unwrapped
<pre>./c++tools/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./fixincludes/configure
./fixincludes/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libdecnumber/configure
./libdecnumber/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libgrust/configure
./libgrust/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libvtv/configure
./libvtv/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libquadmath/configure
./libquadmath/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libffi/configure
./libffi/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in ./libcpp/configure
./libcpp/configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/sh&quot;
patching script interpreter paths in libbacktrace/install-debuginfo-for-buildid.sh
find: &#x27;libbacktrace/install-debuginfo-for-buildid.sh&#x27;: No such file or directory
patching script interpreter paths in runtest
find: &#x27;runtest&#x27;: No such file or directory
substitute(): ERROR: file &#x27;gcc/config/darwin-c.c&#x27; does not exist</pre>
