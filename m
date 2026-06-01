From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsoap: 2.8.108 -> 2.8.142
Date: Mon, 01 Jun 2026 16:53:23 +0000
Message-ID: <526594.c4594690263@nixpkgs.nixlore.dev>
In-Reply-To: <526594@nixpkgs.nixlore.dev>
References: <526594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526594#issuecomment-4594690263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526594`
Commit: `c43688dc45b198799f7e7d47b3c4d57030620ba3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ns-3

  :white_check_mark: 29 packages built:

- apfelgrid
- applgrid
- davix-copy
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gsoap
- hepmc3
- herwig
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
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
<pre>In copy constructor &#x27;ns3::LteRrcSap::CgiInfo::CgiInfo(const ns3::LteRrcSap::CgiInfo&amp;)&#x27;,
    inlined from &#x27;ns3::LteRrcSap::MeasResultEutra::MeasResultEutra(const ns3::LteRrcSap::MeasResultEutra&amp;)&#x27; at /build/source/src/lte/model/lte-rrc-sap.h:668:12,
    inlined from &#x27;constexpr _Tp* std::construct_at(_Tp*, _Args&amp;&amp; ...) [with _Tp = ns3::LteRrcSap::MeasResultEutra; _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_construct.h:110:9,
    inlined from &#x27;static constexpr void std::allocator_traits&lt;std::allocator&lt;_CharT&gt; &gt;::construct(allocator_type&amp;, _Up*, _Args&amp;&amp; ...) [with _Up = ns3::LteRrcSap::MeasResultEutra; _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = std::_List_node&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/alloc_traits.h:676:21,
    inlined from &#x27;std::__cxx11::list&lt;_Tp, _Allocator&gt;::_Node_ptr std::__cxx11::list&lt;_Tp, _Allocator&gt;::_M_create_node(_Args&amp;&amp; ...) [with _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:1106:33,
    inlined from &#x27;void std::__cxx11::list&lt;_Tp, _Allocator&gt;::_M_insert(iterator, _Args&amp;&amp; ...) [with _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:2472:35,
    inlined from &#x27;void std::__cxx11::list&lt;_Tp, _Allocator&gt;::push_back(const value_type&amp;) [with _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:1804:24,
    inlined from &#x27;void ns3::LteUeRrc::SendMeasurementReport(uint8_t)&#x27; at /build/source/src/lte/model/lte-ue-rrc.cc:3003:58:
/build/source/src/lte/model/lte-rrc-sap.h:652:12: error: &#x27;measResultEutra.ns3::LteRrcSap::MeasResultEutra::cgiInfo.ns3::LteRrcSap::CgiInfo::trackingAreaCode&#x27; may be used uninitialized [-Werror=maybe-uninitialized]
  652 |     struct CgiInfo
      |            ^~~~~~~
/build/source/src/lte/model/lte-ue-rrc.cc: In member function &#x27;void ns3::LteUeRrc::SendMeasurementReport(uint8_t)&#x27;:
/build/source/src/lte/model/lte-ue-rrc.cc:2988:44: note: &#x27;measResultEutra&#x27; declared here
 2988 |                 LteRrcSap::MeasResultEutra measResultEutra;
      |                                            ^~~~~~~~~~~~~~~
[ 98%] Linking CXX shared library ../../lib/libns3.44-dsr.so
cc1plus: all warnings being treated as errors
make[2]: *** [src/lte/CMakeFiles/lte.dir/build.make:1689: src/lte/CMakeFiles/lte.dir/model/lte-ue-rrc.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3786: src/lte/CMakeFiles/lte.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
