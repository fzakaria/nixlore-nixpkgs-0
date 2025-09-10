From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Wed, 10 Sep 2025 10:28:29 +0000
Message-ID: <441702.c3274326179@nixpkgs.nixlore.dev>
In-Reply-To: <441702@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#issuecomment-3274326179
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441702`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/17609852471

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `x86_64-linux`

ieda
<pre>  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[1240/1247] Building CXX object src/operation/iPA/test/CMakeFiles/iPowerTest.dir/PropagationTest.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /nix/store/gf3wh0x0rzb1dkx0wx1jvmipydwfzzd5-glibc-2.40-66-dev/include/signal.h:25,
                 from /build/iEDA-src-2025-09-10/src/operation/iPA/test/PropagationTest.cc:17:
/nix/store/gf3wh0x0rzb1dkx0wx1jvmipydwfzzd5-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[1241/1247] Building CXX object src/operation/iNO/test/CMakeFiles/test_run_no.dir/run_no.cpp.o
In file included from /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/os_defines.h:39,
                 from /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/x86_64-unknown-linux-gnu/bits/c++config.h:683,
                 from /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/bits/version.h:49,
                 from /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/include/c++/14.3.0/any:35,
                 from /build/iEDA-src-2025-09-10/src/operation/iNO/api/NoApi.hpp:19,
                 from /build/iEDA-src-2025-09-10/src/operation/iNO/test/run_no.cpp:17:
/nix/store/gf3wh0x0rzb1dkx0wx1jvmipydwfzzd5-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `aarch64-linux`

ieda
<pre>  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[1240/1247] Building CXX object src/operation/iPA/test/CMakeFiles/iPowerTest.dir/PropagationTest.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /nix/store/21hfs53hjb8spgp3558dn7cr0phs38kf-glibc-2.40-66-dev/include/signal.h:25,
                 from /build/iEDA-src-2025-09-10/src/operation/iPA/test/PropagationTest.cc:17:
/nix/store/21hfs53hjb8spgp3558dn7cr0phs38kf-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[1241/1247] Building CXX object src/operation/iNO/test/CMakeFiles/test_run_no.dir/run_no.cpp.o
In file included from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu/bits/os_defines.h:39,
                 from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu/bits/c++config.h:683,
                 from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/bits/version.h:49,
                 from /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/include/c++/14.3.0/any:35,
                 from /build/iEDA-src-2025-09-10/src/operation/iNO/api/NoApi.hpp:19,
                 from /build/iEDA-src-2025-09-10/src/operation/iNO/test/run_no.cpp:17:
/nix/store/21hfs53hjb8spgp3558dn7cr0phs38kf-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
ninja: build stopped: subcommand failed.</pre>
