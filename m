From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Tue, 24 Nov 2026 21:20:52 +0000
Message-ID: <588520.c7144808643@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520#issuecomment-7144808643
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588520`
Commit: `1d6b6f1d0c8b03f806b753bebcf1f4e6bc9d1e72`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- kicadAddons.kikit-library
- kikit
- kicadAddons.kikit

  ❌ 19 packages failed to build:

- haskellPackages.waterfall-cad-examples
- inkcut
- inkscape-extensions.inkcut
- interactive-html-bom-inti-cmnb
- kibot
- python313Packages.gdcm
- python313Packages.dicom2nifti
- python313Packages.itk
- python313Packages.enamlx
- python313Packages.pythonocc-core
- python314Packages.dicom2nifti
- python314Packages.gdcm
- python314Packages.enamlx
- python314Packages.itk
- python314Packages.multiscale-spatial-image
- python314Packages.pythonocc-core
- python313Packages.ngff-zarr
- python314Packages.ngff-zarr
- python313Packages.multiscale-spatial-image

  ✅ 126 packages built:

- chickenPackages_6.chickenEggs.constructive-solid-geometry
- ants
- freecad
- gdcm
- gmsh
- dune3d
- haskellPackages.opencascade-hs
- ezminc
- elastix
- horizon-eda
- csxcad
- haskellPackages.waterfall-cad
- c3d
- elmerfem
- howdy
- itk (itk_5)
- itk_5_2
- cloudcompare
- exhibit
- appcsxcad
- f3d
- bambu-studio
- bambuddy
- haskellPackages.waterfall-cad-svg
- librepcb
- linux-enable-ir-emitter
- mayo
- mirtk
- kicad-testing
- mrtrix
- netgen (python314Packages.netgen-mesher)
- octavePackages.bim
- octavePackages.dicom
- octavePackages.msh
- opencascade-occt
- opencascade-occt_7_6
- opencascade-occt_7_6_1
- opencascade-occt_8
- openems
- openfoam
- interactive-html-bom
- otb
- paraview
- parmmg
- pcl
- prusa-slicer
- kicad
- kicad-small
- padne
- kicad-unstable-small
- optiland
- kicad-testing-small
- python313Packages.gmsh
- kicad-unstable
- orca-slicer
- py3dtiles
- python313Packages.horizon-eda
- atopile
- python313Packages.ifcopenshell
- python313Packages.f3d
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.kiauto
- python313Packages.opencv4Full
- python313Packages.netgen-mesher
- python313Packages.napari-nifti
- python313Packages.kicadcliwrapper
- python313Packages.kicad
- python313Packages.pyradiomics
- python313Packages.emerge
- python313Packages.pyotb
- python313Packages.fast-simplification
- python313Packages.optiland
- python313Packages.vtk
- python313Packages.python-csxcad
- python313Packages.simpleitk
- python313Packages.emsutil
- python314Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.gstools
- python313Packages.padne
- python314Packages.gmsh
- python314Packages.emmiai-noether
- python314Packages.horizon-eda
- python314Packages.ifcopenshell
- python314Packages.fast-simplification
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.kiauto
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.napari-nifti
- python314Packages.gstools
- python314Packages.opencv4Full
- python314Packages.emsutil
- python314Packages.padne
- python314Packages.f3d
- python314Packages.pyotb
- python313Packages.pyvista
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.optiland
- python314Packages.vtk
- python314Packages.torchio
- qcsxcad
- simpleitk
- python314Packages.simpleitk
- super-slicer-beta
- super-slicer (super-slicer-latest)
- vtk (vtk_9_5)
- vtk-dicom
- rtabmap
- vtkWithQt6
- wxinspector
- python314Packages.mayavi
- vtk-full
- python314Packages.atopile
- vtk_9_6
- python313Packages.mayavi
- python313Packages.torchio
- python314Packages.pykrige
- python314Packages.py3dtiles
- python313Packages.pykrige
- python313Packages.py3dtiles
- therion

---

Error logs: `x86_64-linux`

haskellPackages.waterfall-cad-examples
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.KiRJ1fYOaI/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.KiRJ1fYOaI/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/z6cg2gmxlbaq8li8izigz088apc08ci9-waterfall-cad-examples-0.6.3.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --datadir=/nix/store/i279km0lacq73rysf9ng8iv7i1py9jnr-waterfall-cad-examples-0.6.3.2-data/share/ghc-9.12.4.20261102 --docdir=/nix/store/51pdhj3fazij9wignf4kb1q64z4va4v8-waterfall-cad-examples-0.6.3.2-doc/share/doc/waterfall-cad-examples-0.6.3.2 --with-gcc=gcc --package-db=/build/tmp.KiRJ1fYOaI/package.conf.d --ghc-option=-j4 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring waterfall-cad-examples-0.6.3.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    optparse-applicative &gt;=0.17 &amp;&amp; &lt;0.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
</pre>

interactive-html-bom-inti-cmnb
<pre>  File &quot;/nix/store/rkpnaslk0155f0hd3qdcbzm3symhf9xn-interactive-html-bom-inti-cmnb-2.11.2-1/lib/python3.14/site-packages/InteractiveHtmlBom/core/ibom.py&quot;, line 354, in main
    pcbdata, components = parser.parse()
                          ~~~~~~~~~~~~^^
  File &quot;/nix/store/rkpnaslk0155f0hd3qdcbzm3symhf9xn-interactive-html-bom-inti-cmnb-2.11.2-1/lib/python3.14/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 861, in parse
    &quot;silkscreen&quot;: self.parse_drawings_on_layers(
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        drawings, pcbnew.F_SilkS, pcbnew.B_SilkS),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rkpnaslk0155f0hd3qdcbzm3symhf9xn-interactive-html-bom-inti-cmnb-2.11.2-1/lib/python3.14/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 423, in parse_drawings_on_layers
    for drawing in self.parse_drawing(d[1]):
                   ~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/rkpnaslk0155f0hd3qdcbzm3symhf9xn-interactive-html-bom-inti-cmnb-2.11.2-1/lib/python3.14/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 382, in parse_drawing
    s = self.parse_text(d)
  File &quot;/nix/store/rkpnaslk0155f0hd3qdcbzm3symhf9xn-interactive-html-bom-inti-cmnb-2.11.2-1/lib/python3.14/site-packages/InteractiveHtmlBom/ecad/kicad.py&quot;, line 294, in parse_text
    for s in shape.GetSubshapes():
             ~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/qzq5hhdpazdj0n7nwk280x1gmgb50jjk-kicad-base-10.0.8/lib/python3.14/site-packages/pcbnew.py&quot;, line 7613, in __iter__
    item = it.next()  # throws StopIteration when iterator reached the end.
           ^^^^^^^
AttributeError: &#x27;SwigPyIterator&#x27; object has no attribute &#x27;next&#x27;</pre>

python313Packages.gdcm
<pre>       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[ 98%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestSurfaceWriter2.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestImageChangeTransferSyntax5.cxx.o
[ 99%] Building CXX object Testing/Source/MediaStorageAndFileFormat/Cxx/CMakeFiles/gdcmMSFFTests.dir/TestUIDGenerator2.cxx.o
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser3.cxx.o
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestSCUValidation.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMSFFTests
[100%] Built target gdcmMSFFTests
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python313Packages.itk
<pre>[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector+vnl_rational-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+complex_float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+double.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+float.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+int.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+slonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+sshort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uchar.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+uint.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ulonglong.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+ushort.allsizes-.cxx.o
[ 38%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_bignum.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed+vnl_rational.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+double.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_fixed_ref+float.allsizes-.cxx.o
[ 39%] Building CXX object Modules/ThirdParty/VNL/src/vxl/core/vnl/CMakeFiles/itkvnl.dir/Templates/vnl_vector_ref+alltypes.cxx.o
[ 39%] Linking CXX shared library ../../../../../../../Wrapping/Generators/Python/itk/libitkvnl-5.4.so
[ 39%] Built target itkvnl
make: *** [Makefile:159: all] Error 2</pre>

python313Packages.pythonocc-core
<pre>-- Check for working CXX compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenGL: /nix/store/x7d1v0lbqayqnikicyfcx049p8b8c3sk-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Python3: /nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/bin/python3.13 (found version &quot;3.13.18&quot;) found components: Interpreter Development NumPy Development.Module Development.Embed
-- Numpy include directory: /nix/store/zdyfq10nyw3zjw46jz4ikblrlzf6smj8-python3.13-numpy-2.5.4/lib/python3.13/site-packages/numpy/_core/include
-- Python3 interpreter:/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/bin/python3.13
-- Python include directory: /nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/include/python3.13
-- Python library release: /nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/libpython3.13.so
CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find SWIG: Found unsuitable version &quot;4.5.1&quot; for the executable
  &quot;/nix/store/nylz1rrvlq09gjvdhqvh2afm4ikc4rkc-swig-4.5.1/bin/swig&quot; (missing:
  SWIG_EXECUTABLE SWIG_DIR) (Required is version range &quot;4.2.1...4.4.1&quot;)
Call Stack (most recent call first):
  /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindSWIG.cmake:227 (find_package_handle_standard_args)
  CMakeLists.txt:113 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python314Packages.gdcm
<pre>[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser1.cxx.o
[ 99%] Built target gdcmscu
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser2.cxx.o
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx: In function &#x27;PyObject* _wrap_ImageCodec_GetDimensions(PyObject*, PyObject*)&#x27;:
/build/source/build/Wrapping/Python/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx:102844:21: error: &#x27;PyInt_FromLong&#x27; was not declared in this scope; did you mean &#x27;PyLong_FromLong&#x27;?
102844 |       PyObject *o = PyInt_FromLong((long) result[i]);
       |                     ^~~~~~~~~~~~~~
       |                     PyLong_FromLong
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestServiceClassUser3.cxx.o
[ 99%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestSCUValidation.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestEcho.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFind.cxx.o
make[2]: *** [Wrapping/Python/CMakeFiles/gdcmswig.dir/build.make:82: Wrapping/Python/CMakeFiles/gdcmswig.dir/CMakeFiles/gdcmswig.dir/gdcmswigPYTHON_wrap.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2741: Wrapping/Python/CMakeFiles/gdcmswig.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindStudyRootQuery.cxx.o
[100%] Building CXX object Testing/Source/MessageExchangeDefinition/Cxx/CMakeFiles/gdcmMEXDTests.dir/TestFindPatientRootQuery.cxx.o
[100%] Linking CXX executable ../../../../bin/gdcmMEXDTests
[100%] Built target gdcmMEXDTests
make: *** [Makefile:169: all] Error 2</pre>

python314Packages.pythonocc-core
<pre>-- Check for working CXX compiler: /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenGL: /nix/store/x7d1v0lbqayqnikicyfcx049p8b8c3sk-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Python3: /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14 (found version &quot;3.14.10&quot;) found components: Interpreter Development NumPy Development.Module Development.Embed
-- Numpy include directory: /nix/store/9wrqf5b4zw784pgnp34q022y3lj7z1yg-python3.14-numpy-2.5.4/lib/python3.14/site-packages/numpy/_core/include
-- Python3 interpreter:/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14
-- Python include directory: /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/include/python3.14
-- Python library release: /nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/libpython3.14.so
CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find SWIG: Found unsuitable version &quot;4.5.1&quot; for the executable
  &quot;/nix/store/nylz1rrvlq09gjvdhqvh2afm4ikc4rkc-swig-4.5.1/bin/swig&quot; (missing:
  SWIG_EXECUTABLE SWIG_DIR) (Required is version range &quot;4.2.1...4.4.1&quot;)
Call Stack (most recent call first):
  /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindSWIG.cmake:227 (find_package_handle_standard_args)
  CMakeLists.txt:113 (find_package)

-- Configuring incomplete, errors occurred!</pre>
