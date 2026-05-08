From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: 3.4.3 -> 3.5.1
Date: Fri, 08 May 2026 15:12:17 +0000
Message-ID: <512205.c4407515330@nixpkgs.nixlore.dev>
In-Reply-To: <512205@nixpkgs.nixlore.dev>
References: <512205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512205#issuecomment-4407515330
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512205`
Commit: [`9bb3494168a2add12e6de75c301f6f58c5ac5b38`](https://github.com/NixOS/nixpkgs/commit/9bb3494168a2add12e6de75c301f6f58c5ac5b38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bb3494168a2add12e6de75c301f6f58c5ac5b38..pull/512205/head))
Merge: [`900e4d9374d5f228b5389852e9d768c90cb17f13`](https://github.com/NixOS/nixpkgs/commit/900e4d9374d5f228b5389852e9d768c90cb17f13)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/25562059600

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- herwig
- rivet (python313Packages.rivet)
- python314Packages.rivet
- thepeg

  :white_check_mark: 4 packages built:

- fastjet
- fastjet-contrib
- pythia
- sacrifice

---

Error logs: `x86_64-linux`

rivet
<pre>configure: Found YODA library at /nix/store/qiivk7m9f6x7cv3z561gpmlvykdl474f-yoda-2.1.2/lib/libYODA.la
configure: Found YODA header directory at /nix/store/qiivk7m9f6x7cv3z561gpmlvykdl474f-yoda-2.1.2/include
checking for yoda-config... /nix/store/qiivk7m9f6x7cv3z561gpmlvykdl474f-yoda-2.1.2/lib/../bin/yoda-config
checking YODA version using yoda-config... 2.1.2
checking YODA Python path using yoda-config... /nix/store/qiivk7m9f6x7cv3z561gpmlvykdl474f-yoda-2.1.2/lib/python3.13/site-packages
configure: YODA configured without HDF5 support, not building extra HDF5 compatibility tools
configure: Found HepMC3 library at /nix/store/c0vg8ysjkc9g8abq2glfs4hy9jxlm278-hepmc3-3.3.1/lib/libHepMC3.so
configure: Found HepMC3 header directory at /nix/store/c0vg8ysjkc9g8abq2glfs4hy9jxlm278-hepmc3-3.3.1/include
configure: HepMC version is 3.03.01 -&gt; 331
configure: Found fastjet library at /nix/store/d8xp1lh3ykpy1rdmywb84ykrpk7ihk0k-fastjet-3.5.1/lib/libfastjet.so
configure: Found fastjet header directory at /nix/store/d8xp1lh3ykpy1rdmywb84ykrpk7ihk0k-fastjet-3.5.1/include
checking for fastjet-config... /nix/store/d8xp1lh3ykpy1rdmywb84ykrpk7ihk0k-fastjet-3.5.1/bin/fastjet-config
checking FastJet version using fastjet-config... 3.5.1
configure: FastJet lib flags:  -lfastjetcontribfragile -lfastjettools
configure: FastJet ld flags: -L/nix/store/d8xp1lh3ykpy1rdmywb84ykrpk7ihk0k-fastjet-3.5.1/lib
checking for fastjet/D0RunIIConePlugin.hh... yes
checking for fastjet/TrackJetPlugin.hh... yes
checking for fastjet/contrib/SoftDrop.hh... yes
checking FastJet test program compilation... failed
configure: error: Couldn&#x27;t build FastJet test program: are your FastJet and FastJet Contrib versions up to date, and did you install Contrib with &#x27;make fragile-shared-install&#x27;?</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- rivet (python313Packages.rivet)
- python314Packages.rivet
- thepeg

  :white_check_mark: 4 packages built:

- fastjet
- fastjet-contrib
- pythia
- sacrifice

---

Error logs: `aarch64-linux`

rivet
<pre>configure: Found YODA library at /nix/store/admgfp2s4hnsma7v3yi10fg14phxpnhx-yoda-2.1.2/lib/libYODA.la
configure: Found YODA header directory at /nix/store/admgfp2s4hnsma7v3yi10fg14phxpnhx-yoda-2.1.2/include
checking for yoda-config... /nix/store/admgfp2s4hnsma7v3yi10fg14phxpnhx-yoda-2.1.2/lib/../bin/yoda-config
checking YODA version using yoda-config... 2.1.2
checking YODA Python path using yoda-config... /nix/store/admgfp2s4hnsma7v3yi10fg14phxpnhx-yoda-2.1.2/lib/python3.13/site-packages
configure: YODA configured without HDF5 support, not building extra HDF5 compatibility tools
configure: Found HepMC3 library at /nix/store/pqb31378ga9l9183mfxs4yhkh3sph60x-hepmc3-3.3.1/lib/libHepMC3.so
configure: Found HepMC3 header directory at /nix/store/pqb31378ga9l9183mfxs4yhkh3sph60x-hepmc3-3.3.1/include
configure: HepMC version is 3.03.01 -&gt; 331
configure: Found fastjet library at /nix/store/cn35dfdv3kanf8g9gg2z8rkbczkwq8hq-fastjet-3.5.1/lib/libfastjet.so
configure: Found fastjet header directory at /nix/store/cn35dfdv3kanf8g9gg2z8rkbczkwq8hq-fastjet-3.5.1/include
checking for fastjet-config... /nix/store/cn35dfdv3kanf8g9gg2z8rkbczkwq8hq-fastjet-3.5.1/bin/fastjet-config
checking FastJet version using fastjet-config... 3.5.1
configure: FastJet lib flags:  -lfastjetcontribfragile -lfastjettools
configure: FastJet ld flags: -L/nix/store/cn35dfdv3kanf8g9gg2z8rkbczkwq8hq-fastjet-3.5.1/lib
checking for fastjet/D0RunIIConePlugin.hh... yes
checking for fastjet/TrackJetPlugin.hh... yes
checking for fastjet/contrib/SoftDrop.hh... yes
checking FastJet test program compilation... failed
configure: error: Couldn&#x27;t build FastJet test program: are your FastJet and FastJet Contrib versions up to date, and did you install Contrib with &#x27;make fragile-shared-install&#x27;?</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- rivet (python313Packages.rivet)
- python314Packages.rivet
- sacrifice

  :white_check_mark: 3 packages built:

- fastjet
- fastjet-contrib
- pythia

---

Error logs: `x86_64-darwin`

rivet
<pre>configure: Found YODA library at /nix/store/ncjf3bkrydl5y8wjcmiazdgsqjv40l76-yoda-2.1.2/lib/libYODA.la
configure: Found YODA header directory at /nix/store/ncjf3bkrydl5y8wjcmiazdgsqjv40l76-yoda-2.1.2/include
checking for yoda-config... /nix/store/ncjf3bkrydl5y8wjcmiazdgsqjv40l76-yoda-2.1.2/lib/../bin/yoda-config
checking YODA version using yoda-config... 2.1.2
checking YODA Python path using yoda-config... /nix/store/ncjf3bkrydl5y8wjcmiazdgsqjv40l76-yoda-2.1.2/lib/python3.13/site-packages
configure: YODA configured without HDF5 support, not building extra HDF5 compatibility tools
configure: Found HepMC3 library at /nix/store/x7s3jfgm0lszbm0402ch5hh4fl01ds1d-hepmc3-3.3.1/lib/libHepMC3.dylib
configure: Found HepMC3 header directory at /nix/store/x7s3jfgm0lszbm0402ch5hh4fl01ds1d-hepmc3-3.3.1/include
configure: HepMC version is 3.03.01 -&gt; 331
configure: Found fastjet library at /nix/store/x27pyzjjhj18ramvcchgwibqz9qzccvg-fastjet-3.5.1/lib/libfastjet.dylib
configure: Found fastjet header directory at /nix/store/x27pyzjjhj18ramvcchgwibqz9qzccvg-fastjet-3.5.1/include
checking for fastjet-config... /nix/store/x27pyzjjhj18ramvcchgwibqz9qzccvg-fastjet-3.5.1/bin/fastjet-config
checking FastJet version using fastjet-config... 3.5.1
configure: FastJet lib flags:  -lfastjetcontribfragile -lfastjettools
configure: FastJet ld flags: -L/nix/store/x27pyzjjhj18ramvcchgwibqz9qzccvg-fastjet-3.5.1/lib
checking for fastjet/D0RunIIConePlugin.hh... yes
checking for fastjet/TrackJetPlugin.hh... yes
checking for fastjet/contrib/SoftDrop.hh... yes
checking FastJet test program compilation... failed
configure: error: Couldn&#x27;t build FastJet test program: are your FastJet and FastJet Contrib versions up to date, and did you install Contrib with &#x27;make fragile-shared-install&#x27;?</pre>

sacrifice
<pre>      Pythia8::PTRelVetoedShower::doVetoMPIStep(int, Pythia8::Event const&amp;) in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::PTRelVetoedShower::doVetoFSREmission(int, Pythia8::Event const&amp;, int, bool) in SacrificePlugin_la-PTRelVetoedShower.o
      void std::__1::__uninitialized_allocator_relocate[abi:fe200100]&lt;std::__1::allocator&lt;Pythia8::Particle&gt;, Pythia8::Particle*&gt;(std::__1::allocator&lt;Pythia8::Particle&gt;&amp;, Pythia8::Particle*, Pythia8::Particle*, Pythia8::Particle*) in SacrificePlugin_la-PTRelVetoedShower.o
      ...
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  &quot;vtable for Pythia8::UserHooks&quot;, referenced from:
      Pythia8::PoWHEGVetoedShower::PoWHEGVetoedShower() in SacrificePlugin_la-PoWHEGVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PoWHEGVetoedShower.o
      Pythia8::PTRelVetoedShower::PTRelVetoedShower() in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PTRelVetoedShower.o
      Pythia8::PTRel_boostVetoedShower::PTRel_boostVetoedShower() in SacrificePlugin_la-PTRel_boostVetoedShower.o
      Pythia8::UserHooks::~UserHooks() in SacrificePlugin_la-PTRel_boostVetoedShower.o
      Pythia8::QCDVetoedShower::QCDVetoedShower() in SacrificePlugin_la-QCDVetoedShower.o
      ...
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:443: SacrificePlugin.la] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-9924-1295835204/Sacrifice-1.0.0/UserHooks&#x27;
make: *** [Makefile:427: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rivet (python313Packages.rivet)
- python314Packages.rivet

  :white_check_mark: 3 packages built:

- fastjet
- fastjet-contrib
- pythia

---

Error logs: `aarch64-darwin`

rivet
<pre>configure: Found YODA library at /nix/store/6b1vjhpzdhk59nl7nswv3dqpmq6qmbcg-yoda-2.1.2/lib/libYODA.la
configure: Found YODA header directory at /nix/store/6b1vjhpzdhk59nl7nswv3dqpmq6qmbcg-yoda-2.1.2/include
checking for yoda-config... /nix/store/6b1vjhpzdhk59nl7nswv3dqpmq6qmbcg-yoda-2.1.2/lib/../bin/yoda-config
checking YODA version using yoda-config... 2.1.2
checking YODA Python path using yoda-config... /nix/store/6b1vjhpzdhk59nl7nswv3dqpmq6qmbcg-yoda-2.1.2/lib/python3.13/site-packages
configure: YODA configured without HDF5 support, not building extra HDF5 compatibility tools
configure: Found HepMC3 library at /nix/store/hg602b9hs5rxkrm43pj87fxs452vz30j-hepmc3-3.3.1/lib/libHepMC3.dylib
configure: Found HepMC3 header directory at /nix/store/hg602b9hs5rxkrm43pj87fxs452vz30j-hepmc3-3.3.1/include
configure: HepMC version is 3.03.01 -&gt; 331
configure: Found fastjet library at /nix/store/jldafa8sb7a1pxapj8yjanqilm732122-fastjet-3.5.1/lib/libfastjet.dylib
configure: Found fastjet header directory at /nix/store/jldafa8sb7a1pxapj8yjanqilm732122-fastjet-3.5.1/include
checking for fastjet-config... /nix/store/jldafa8sb7a1pxapj8yjanqilm732122-fastjet-3.5.1/bin/fastjet-config
checking FastJet version using fastjet-config... 3.5.1
configure: FastJet lib flags:  -lfastjetcontribfragile -lfastjettools
configure: FastJet ld flags: -L/nix/store/jldafa8sb7a1pxapj8yjanqilm732122-fastjet-3.5.1/lib
checking for fastjet/D0RunIIConePlugin.hh... yes
checking for fastjet/TrackJetPlugin.hh... yes
checking for fastjet/contrib/SoftDrop.hh... yes
checking FastJet test program compilation... failed
configure: error: Couldn&#x27;t build FastJet test program: are your FastJet and FastJet Contrib versions up to date, and did you install Contrib with &#x27;make fragile-shared-install&#x27;?</pre>
