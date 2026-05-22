From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.snakemake: 9.16.3 -> 9.21.0
Date: Fri, 22 May 2026 11:17:49 +0000
Message-ID: <522808.c4518176150@nixpkgs.nixlore.dev>
In-Reply-To: <522808@nixpkgs.nixlore.dev>
References: <522808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522808#issuecomment-4518176150
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522808`
Commit: `5d6beea86ec1d9969ddb2408ffa7919a2d3fa7c9`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- apfelgrid
- applgrid
- ns-3
- root
- xfitter

  :white_check_mark: 40 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- hepmc3
- herwig
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.xrootd
- rucio
- thepeg
- xrootd
- yoda-with-root

---

applgrid
<pre>   65 |     (*itr++);
      |          ^~
In file included from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/string:50,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/locale_classes.h:42,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/ios_base.h:43,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/ios:46,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/ostream.h:43,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/ostream:42,
                 from /nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/iostream:43,
                 from integral.cxx:14:
/nix/store/0v3qqlagz7jbrlx3brdrmlp5xmrvl6dx-gfortran-15.2.0/include/c++/15.2.0/bits/stl_iterator.h:1089:7: note: declared here
 1089 |       operator*() const _GLIBCXX_NOEXCEPT
      |       ^~~~~~~~
rootcint -f TFileStringDict.cxx -c TFileString.h -I..
Error: No selection rules specified and creation of C++ module not requested: did you forget to specify a selection file or to request the creation of a C++ module?
make[2]: *** [Makefile:1030: TFileStringDict.cxx] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

ns-3
<pre>    inlined from &#x27;static constexpr void std::allocator_traits&lt;std::allocator&lt;_CharT&gt; &gt;::construct(allocator_type&amp;, _Up*, _Args&amp;&amp; ...) [with _Up = ns3::LteRrcSap::MeasResultEutra; _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = std::_List_node&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/alloc_traits.h:676:21,
    inlined from &#x27;std::__cxx11::list&lt;_Tp, _Allocator&gt;::_Node_ptr std::__cxx11::list&lt;_Tp, _Allocator&gt;::_M_create_node(_Args&amp;&amp; ...) [with _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:1106:33,
    inlined from &#x27;void std::__cxx11::list&lt;_Tp, _Allocator&gt;::_M_insert(iterator, _Args&amp;&amp; ...) [with _Args = {const ns3::LteRrcSap::MeasResultEutra&amp;}; _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:2472:35,
    inlined from &#x27;void std::__cxx11::list&lt;_Tp, _Allocator&gt;::push_back(const value_type&amp;) [with _Tp = ns3::LteRrcSap::MeasResultEutra; _Alloc = std::allocator&lt;ns3::LteRrcSap::MeasResultEutra&gt;]&#x27; at /nix/store/qxaq7jz61a6zkr2mq49i0zvqip2m2jj8-gcc-15.2.0/include/c++/15.2.0/bits/stl_list.h:1804:24,
    inlined from &#x27;void ns3::LteUeRrc::SendMeasurementReport(uint8_t)&#x27; at /build/source/src/lte/model/lte-ue-rrc.cc:3003:58:
/build/source/src/lte/model/lte-rrc-sap.h:652:12: error: &#x27;measResultEutra.ns3::LteRrcSap::MeasResultEutra::cgiInfo.ns3::LteRrcSap::CgiInfo::trackingAreaCode&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
  652 |     struct CgiInfo
      |            ^~~~~~~
/build/source/src/lte/model/lte-ue-rrc.cc: In member function &#x27;void ns3::LteUeRrc::SendMeasurementReport(uint8_t)&#x27;:
/build/source/src/lte/model/lte-ue-rrc.cc:2988:44: note: &#x27;measResultEutra&#x27; declared here
 2988 |                 LteRrcSap::MeasResultEutra measResultEutra;
      |                                            ^~~~~~~~~~~~~~~
[ 99%] Linking CXX shared library ../../lib/libns3.44-aodv.so
[ 99%] Linking CXX shared library ../../lib/libns3.44-dsdv.so
cc1plus: all warnings being treated as errors
make[2]: *** [src/lte/CMakeFiles/lte.dir/build.make:1689: src/lte/CMakeFiles/lte.dir/model/lte-ue-rrc.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3786: src/lte/CMakeFiles/lte.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 99%] Linking CXX shared library ../../lib/libns3.44-dsr.so
make: *** [Makefile:136: all] Error 2</pre>
