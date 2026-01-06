From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: build with OpenShadingLanguage support; openimageio: build with python; openshadinglanguage: improve; openusd: improve
Date: Tue, 06 Jan 2026 04:07:44 +0000
Message-ID: <459786.c3713028940@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786#issuecomment-3713028940
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459786`
Commit: `eb651e2dd3093e05fd0b26edca74c27358638d6b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- olive-editor
- python313Packages.openusd
- python314Packages.openusd

  :white_check_mark: 63 packages built:

- arrow
- blender
- blendfarm
- colmap
- colmapWithCuda
- embree
- exhibit
- f3d
- f3d.man
- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_5.godot, godot_4, godot_4_5)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot.debug (godotPackages.godot.debug, godotPackages_4.godot.debug, godotPackages_4_5.godot.debug, godot_4.debug, godot_4_5.debug)
- godot.man (godotPackages.godot.man, godotPackages_4.godot.man, godotPackages_4_5.godot.man, godot_4.man, godot_4_5.man)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_5.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_5.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_5.export-template-mono.debug)
- godotPackages.export-template.debug (godotPackages_4.export-template.debug, godotPackages_4_5.export-template.debug)
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godotPackages_4_3.export-template.debug
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_3.debug (godotPackages_4_3.godot.debug)
- godot_4_3.man (godotPackages_4_3.godot.man)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godotPackages_4_4.export-template-mono.debug
- godotPackages_4_4.export-template.debug
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_4.debug (godotPackages_4_4.godot.debug)
- godot_4_4.man (godotPackages_4_4.godot.man)
- gpupad
- materialx (python313Packages.materialx)
- meshlab
- opengamepadui
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- openusd
- pixelorama
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.f3d.man
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.pymeshlab

---
### `aarch64-darwin`

  :white_check_mark: 23 packages built:

- colmap
- embree
- f3d
- materialx (python313Packages.materialx)
- meshlab
- openimageio (python313Packages.openimageio)
- openimageio.bin (python313Packages.openimageio.bin)
- openimageio.dev (python313Packages.openimageio.dev)
- openimageio.doc (python313Packages.openimageio.doc)
- openshadinglanguage (python313Packages.openshadinglanguage)
- openusd
- python313Packages.f3d
- python313Packages.openusd
- python313Packages.pymeshlab
- python314Packages.f3d
- python314Packages.materialx
- python314Packages.openimageio
- python314Packages.openimageio.bin
- python314Packages.openimageio.dev
- python314Packages.openimageio.doc
- python314Packages.openshadinglanguage
- python314Packages.openusd
- python314Packages.pymeshlab

---

Error logs: `x86_64-linux`

olive-editor
<pre>  344 |     [[nodiscard]] QString arg(const T &amp;a, int fieldWidth = 0, QChar fillChar = u&#x27; &#x27;) const
      |                           ^~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h:344:27: note: template argument deduction/substitution failed:
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h:343:47: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, bool&gt;&#x27;
  343 |     template &lt;typename T, if_string_like&lt;T&gt; = true&gt;
      |                                               ^~~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note: candidate 4: &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const&#x27;
  364 |     arg(Args &amp;&amp;...args) const
      |     ^~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note: template argument deduction/substitution failed:
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h: In substitution of &#x27;template&lt;class ... Args&gt; typename std::enable_if&lt;((sizeof... (Args) &gt;= 2) &amp;&amp; conjunction_v&lt;std::conjunction&lt;std::negation&lt;QtPrivate::treat_as_integral_arg&lt;typename std::remove_cv&lt;Args&gt;::type&gt; &gt;, std::is_convertible&lt;Args, QAnyStringView&gt; &gt;...&gt;), QString&gt;::type QString::arg(Args&amp;&amp; ...) const [with Args = {const olive::core::SampleFormat&amp;, int, int}]&#x27;:
/build/source/app/ui/humanstrings.cpp:63:74:   required from here
   63 |   return QCoreApplication::translate(&quot;AudioParams&quot;, &quot;Unknown (0x%1)&quot;).arg(f, 1, 16);
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore/qstring.h:364:5: error: no type named &#x27;type&#x27; in &#x27;struct std::enable_if&lt;false, QString&gt;&#x27;
  364 |     arg(Args &amp;&amp;...args) const
      |     ^~~
make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4721: app/CMakeFiles/libolive-editor.dir/ui/humanstrings.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python313Packages.openusd
<pre>[3138/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/primTypePruningSceneIndex.cpp.o
[3139/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/implicitSurfaceSceneIndex.cpp.o
[3140/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/tetMeshConversionSceneIndex.cpp.o
[3141/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/renderSettingsFilteringSceneIndex.cpp.o
[3142/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/lightLinkingSceneIndex.cpp.o
[3143/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/unitTestDelegate.cpp.o
In file included from /build/source/pxr/imaging/hd/unitTestDelegate.cpp:7:
In member function ‘pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp; pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::operator=(pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer&amp;&amp;)’,
    inlined from ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’ at /build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34:
/build/source/pxr/imaging/hd/unitTestDelegate.h:477:12: warning: ‘&lt;anonymous&gt;.pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::_Instancer::rootTransform’ is used uninitialized [-Wuninitialized]
  477 |     struct _Instancer {
      |            ^~~~~~~~~~
/build/source/pxr/imaging/hd/unitTestDelegate.cpp: In member function ‘void pxrInternal_v0_25_5__pxrReserved__::HdUnitTestDelegate::AddInstancer(const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::SdfPath&amp;, const pxrInternal_v0_25_5__pxrReserved__::GfMatrix4f&amp;)’:
/build/source/pxr/imaging/hd/unitTestDelegate.cpp:338:34: note: ‘&lt;anonymous&gt;’ declared here
  338 |     _instancers[id] = _Instancer();
      |                                  ^
[3144/4282] Building CXX object pxr/imaging/hd/CMakeFiles/hd.dir/retainedDataSource.cpp.o
[3145/4282] Building CXX object pxr/imaging/hdsi/CMakeFiles/hdsi.dir/pinnedCurveExpandingSceneIndex.cpp.o
[3146/4282] Building CXX object pxr/usd/usd/CMakeFiles/usd.dir/stage.cpp.o
ninja: build stopped: subcommand failed.</pre>

python314Packages.openusd
<pre>    inlined from ‘void pxrInternal_v0_25_5__pxrReserved__::_AddValuesToValueContext(std::deque&lt;Sdf_ParserHelpers::Value&gt;*, Sdf_ParserValueContext*, int)’ at /build/source/pxr/usd/sdf/schema.cpp:1531:37,
    inlined from ‘void pxrInternal_v0_25_5__pxrReserved__::_AddValuesToValueContext(std::deque&lt;Sdf_ParserHelpers::Value&gt;*, Sdf_ParserValueContext*, int)’ at /build/source/pxr/usd/sdf/schema.cpp:1531:37,
    inlined from ‘pxrInternal_v0_25_5__pxrReserved__::VtValue pxrInternal_v0_25_5__pxrReserved__::_ParseValue.constprop(const std::string&amp;, const JsValue&amp;, std::string*)’ at /build/source/pxr/usd/sdf/schema.cpp:1576:33:
/build/source/pxr/usd/sdf/schema.cpp:1530:69: warning: array subscript 2 is above array bounds of ‘size_t [2]’ {aka ‘long unsigned int [2]’} [-Warray-bounds=]
 1530 |         for (size_t i = 0; i &lt; context-&gt;valueTupleDimensions.d[level]; i++) {
      |                                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
In file included from /build/source/pxr/usd/sdf/types.h:21,
                 from /build/source/pxr/usd/sdf/schema.h:13,
                 from /build/source/pxr/usd/sdf/schema.cpp:9:
/build/source/pxr/usd/sdf/valueTypeName.h: In function ‘pxrInternal_v0_25_5__pxrReserved__::VtValue pxrInternal_v0_25_5__pxrReserved__::_ParseValue.constprop(const std::string&amp;, const JsValue&amp;, std::string*)’:
/build/source/pxr/usd/sdf/valueTypeName.h:45:12: note: while referencing ‘pxrInternal_v0_25_5__pxrReserved__::SdfTupleDimensions::d’
   45 |     size_t d[2];
      |            ^
[2774/4282] Building CXX object pxr/usd/sdf/CMakeFiles/sdf.dir/types.cpp.o
[2775/4282] Building CXX object pxr/usd/sdf/CMakeFiles/sdf.dir/textFileFormatParser.cpp.o
FAILED: [code=1] pxr/usd/sdf/CMakeFiles/sdf.dir/textFileFormatParser.cpp.o
/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ -DARCH_EXPORTS=1 -DAR_EXPORTS=1 -DBOOST_EXPORTS=1 -DBOOST_NO_CXX98_FUNCTION_BASE -DCAMERAUTIL_EXPORTS=1 -DGARCH_EXPORTS=1 -DGEOMUTIL_EXPORTS=1 -DGF_EXPORTS=1 -DGLF_EXPORTS=1 -DGLX_GLXEXT_PROTOTYPES -DGL_GLEXT_PROTOTYPES -DHDAR_EXPORTS=1 -DHDEMBREE_EXPORTS=1 -DHDGP_EXPORTS=1 -DHDMTLX_EXPORTS=1 -DHDSI_EXPORTS=1 -DHDSTORM_EXPORTS=1 -DHDST_EXPORTS=1 -DHDX_EXPORTS=1 -DHD_EXPORTS=1 -DHF_EXPORTS=1 -DHGIGL_EXPORTS=1 -DHGIINTEROP_EXPORTS=1 -DHGI_EXPORTS=1 -DHIOAVIF_EXPORTS=1 -DHIO_EXPORTS=1 -DJS_EXPORTS=1 -DKIND_EXPORTS=1 -DMFB_ALT_PACKAGE_NAME=sdf -DMFB_PACKAGE_MODULE=Sdf -DMFB_PACKAGE_NAME=sdf -DNDR_EXPORTS=1 -DPCP_EXPORTS=1 -DPEGTL_EXPORTS=1 -DPLUG_EXPORTS=1 -DPXOSD_EXPORTS=1 -DPXR_BOOST_PYTHON_NO_PY_SIGNATURES -DPXR_BUILD_LOCATION=usd -DPXR_GL_SUPPORT_ENABLED -DPXR_MATERIALX_SUPPORT_ENABLED -DPXR_OSL_SUPPORT_ENABLED -DPXR_PLUGIN_BUILD_LOCATION=../plugin/usd -DPXR_X11_SUPPORT_ENABLED -DPYTHON_EXPORTS=1 -DSDF_EXPORTS=1 -DSDRGLSLFX_EXPORTS=1 -DSDROSL_EXPORTS=1 -DSDR_EXPORTS=1 -DTF_EXPORTS=1 -DTRACE_EXPORTS=1 -DTS_EXPORTS=1 -DUSDABC_EXPORTS=1 -DUSDAPPUTILS_EXPORTS=1 -DUSDBAKEMTLX_EXPORTS=1 -DUSDDRACO_EXPORTS=1 -DUSDGEOMVALIDATORS_EXPORTS=1 -DUSDGEOM_EXPORTS=1 -DUSDHYDRA_EXPORTS=1 -DUSDIMAGINGGL_EXPORTS=1 -DUSDIMAGING_EXPORTS=1 -DUSDLUX_EXPORTS=1 -DUSDMEDIA_EXPORTS=1 -DUSDMTLX_EXPORTS=1 -DUSDPHYSICSVALIDATORS_EXPORTS=1 -DUSDPHYSICS_EXPORTS=1 -DUSDPROCIMAGING_EXPORTS=1 -DUSDPROC_EXPORTS=1 -DUSDRENDER_EXPORTS=1 -DUSDRIPXRIMAGING_EXPORTS=1 -DUSDRI_EXPORTS=1 -DUSDSEMANTICS_EXPORTS=1 -DUSDSHADERS_EXPORTS=1 -DUSDSHADEVALIDATORS_EXPORTS=1 -DUSDSHADE_EXPORTS=1 -DUSDSKELIMAGING_EXPORTS=1 -DUSDSKELVALIDATORS_EXPORTS=1 -DUSDSKEL_EXPORTS=1 -DUSDUI_EXPORTS=1 -DUSDUTILSVALIDATORS_EXPORTS=1 -DUSDUTILS_EXPORTS=1 -DUSDVALIDATION_EXPORTS=1 -DUSDVOLIMAGING_EXPORTS=1 -DUSDVOL_EXPORTS=1 -DUSD_EXPORTS=1 -DVT_EXPORTS=1 -DWORK_EXPORTS=1 -I/build/source/build/pxr/usd/sdf -I/build/source/pxr/usd/sdf -I/build/source/build/include -isystem /nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/include/python3.14 -Wall -Wformat-security -pthread -Wno-deprecated -Wno-deprecated-declarations -Wno-unused-local-typedefs -Wno-maybe-uninitialized  -O3 -DNDEBUG -std=c++17 -fPIC -MD -MT pxr/usd/sdf/CMakeFiles/sdf.dir/textFileFormatParser.cpp.o -MF pxr/usd/sdf/CMakeFiles/sdf.dir/textFileFormatParser.cpp.o.d -o pxr/usd/sdf/CMakeFiles/sdf.dir/textFileFormatParser.cpp.o -c /build/source/pxr/usd/sdf/textFileFormatParser.cpp
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
ninja: build stopped: subcommand failed.</pre>
