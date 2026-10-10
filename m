From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voms: 2.1.3 -> 2.1.4
Date: Sat, 10 Oct 2026 15:44:48 +0000
Message-ID: <571827.c6099259155@nixpkgs.nixlore.dev>
In-Reply-To: <571827@nixpkgs.nixlore.dev>
References: <571827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571827#issuecomment-6099259155
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571827`
Commit: `c7046dfc4a41632a49c8a14f5a95f52d0cd423ab`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ns-3

  :white_check_mark: 30 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python314Packages.gfal2-util)
- hepmc3 (python313Packages.hepmc3, python314Packages.hepmc3)
- herwig
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- python313Packages.hepdata-converter
- python313Packages.rivet
- python313Packages.root
- python313Packages.rucio
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.hepdata-converter
- rivet (python314Packages.rivet)
- python314Packages.root
- python314Packages.rucio
- python314Packages.snakemake-storage-plugin-xrootd
- python314Packages.xrootd
- root
- rucio
- thepeg
- voms
- xfitter
- xrootd
- yoda-with-root

---

ns-3
<pre>[ 42%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/spectrum-transmit-filter.cc.o
[ 42%] Building CXX object src/internet/CMakeFiles/internet.dir/model/ipv4-l3-protocol.cc.o
[ 42%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/spectrum-value.cc.o
/build/source/src/internet/model/ipv4-l3-protocol.cc: In member function &#x27;virtual void ns3::Ipv4L3Protocol::Send(ns3::Ptr&lt;ns3::Packet&gt;, ns3::Ipv4Address, ns3::Ipv4Address, uint8_t, ns3::Ptr&lt;ns3::Ipv4Route&gt;)&#x27;:
/build/source/src/internet/model/ipv4-l3-protocol.cc:781:18: error: variable &#x27;ifaceIndex&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Werror=unused-but-set-variable=8;;]
  781 |         uint32_t ifaceIndex = 0;
      |                  ^~~~~~~~~~
[ 42%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/three-gpp-channel-model.cc.o
cc1plus: all warnings being treated as errors
make[2]: *** [src/internet/CMakeFiles/internet.dir/build.make:597: src/internet/CMakeFiles/internet.dir/model/ipv4-l3-protocol.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3618: src/internet/CMakeFiles/internet.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/three-gpp-spectrum-propagation-loss-model.cc.o
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/trace-fading-loss-model.cc.o
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/tv-spectrum-transmitter.cc.o
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/two-ray-spectrum-propagation-loss-model.cc.o
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/waveform-generator.cc.o
[ 43%] Building CXX object src/spectrum/CMakeFiles/spectrum.dir/model/wraparound-model.cc.o
[ 43%] Linking CXX shared library ../../lib/libns3.47-spectrum.so
make: *** [Makefile:136: all] Error 2</pre>
