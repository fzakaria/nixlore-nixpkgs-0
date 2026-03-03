From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.38.00 -> 6.38.02
Date: Tue, 03 Mar 2026 16:36:51 +0000
Message-ID: <493967.c3992222025@nixpkgs.nixlore.dev>
In-Reply-To: <493967@nixpkgs.nixlore.dev>
References: <493967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493967#issuecomment-3992222025
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493967`
Commit: `61878d569eb08443403ba73fa580f3253e5cc2cf`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ns-3

  :white_check_mark: 15 packages built:

- apfelgrid
- applgrid
- hepmc3
- herwig
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- root
- root.debug
- thepeg
- xfitter
- yoda-with-root

---

Error logs: `x86_64-linux`

ns-3
<pre>    inlined from 'constexpr void std::vector<_Tp, _Alloc>::resize(size_type, const value_type&) [with _Tp = unsigned char; _Alloc = std::allocator<unsigned char>]' at /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1167:18,
    inlined from 'ns3::LteUeMac::LteUeMac()' at /build/source/src/lte/model/lte-ue-mac.cc:246:42:
/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:151:73: note: at offset 22 into destination object of size [1, 13] allocated by 'operator new'
  151 |         return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
      |                                                                         ^
/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:151:73: note: at offset [6, 13] into destination object of size [1, 13] allocated by 'operator new'
/nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:151:73: note: at offset 22 into destination object of size [1, 13] allocated by 'operator new'
cc1plus: all warnings being treated as errors
make[2]: *** [src/lte/CMakeFiles/lte.dir/build.make:1619: src/lte/CMakeFiles/lte.dir/model/lte-ue-mac.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3786: src/lte/CMakeFiles/lte.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/ss-service-flow-manager.cc.o
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/bs-service-flow-manager.cc.o
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/ipcs-classifier.cc.o
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/ipcs-classifier-record.cc.o
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/wimax-tlv.cc.o
[ 87%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/cs-parameters.cc.o
[ 88%] Building CXX object src/wimax/CMakeFiles/wimax.dir/model/wimax-mac-to-mac-header.cc.o
[ 88%] Linking CXX shared library ../../lib/libns3.44-wimax.so
make: *** [Makefile:136: all] Error 2</pre>
