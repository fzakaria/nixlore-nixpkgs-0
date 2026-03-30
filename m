From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow5: init at 7.55
Date: Mon, 30 Mar 2026 07:23:10 +0000
Message-ID: <504152.c4152839392@nixpkgs.nixlore.dev>
In-Reply-To: <504152@nixpkgs.nixlore.dev>
References: <504152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504152#issuecomment-4152839392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504152`
Commit: [`ab9a493ea735802e54c2b8e4e81d0c8894933948`](https://github.com/NixOS/nixpkgs/commit/ab9a493ea735802e54c2b8e4e81d0c8894933948) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab9a493ea735802e54c2b8e4e81d0c8894933948..pull/504152/head))
Merge: [`96cc47ee0e45c793c5d7d0e13990eee780959d55`](https://github.com/NixOS/nixpkgs/commit/96cc47ee0e45c793c5d7d0e13990eee780959d55)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23732097120

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504152-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vhirk4axawqp0bq012qcl1lvmfs2xr6j-flow5-7.55
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504152-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x08snw48fc9d9328s3ajxspaw7ivw9nx-flow5-7.55
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flow5

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flow5

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flow5

---

Error logs: `x86_64-darwin`

flow5
<pre>In file included from ../../../../store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qobject.h:10:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qobjectdefs.h:12:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qnamespace.h:12:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qglobal.h:51:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qatomic.h:9:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qbasicatomic.h:9:
In file included from /nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qatomic_cxx11.h:10:
/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qyieldcpu.h:37:5: warning: implicitly declaring library function &#x27;__yield&#x27; with type &#x27;void ()&#x27; [-Wimplicit-function-declaration]
   37 |     __yield();              // Generic
      |     ^
/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib/QtCore.framework/Headers/qyieldcpu.h:37:5: note: include the header &lt;arm_acle.h&gt; or explicitly provide a declaration for &#x27;__yield&#x27;
1 warning generated.
1 warning generated.
rm -f libfl5-lib.1.0.0.dylib libfl5-lib.dylib libfl5-lib.1.dylib libfl5-lib.1.0.dylib
/nix/store/para3x3q9gsaq12zhw6zxnvbid9rviii-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch x86_64  -arch arm64 -isysroot /nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=13 -single_module -dynamiclib -compatibility_version	1.0 -current_version	1.0.0 -install_name	@executable_path/../Frameworks/libfl5-lib.1.dylib -o libfl5-lib.1.0.0.dylib objects/planepolar.o objects/planepolarext.o objects/fl5core.o objects/xmlplanepolarreader.o objects/xmlplanepolarwriter.o objects/boattask.o objects/llttask.o objects/p3analysis.o objects/p3linanalysis.o objects/p3unianalysis.o objects/p4analysis.o objects/panelanalysis.o objects/planetask.o objects/task3d.o objects/api.o objects/node2d.o objects/pslg2d.o objects/quad2d.o objects/segment2d.o objects/bezierspline.o objects/bspline.o objects/cubicspline.o objects/pointspline.o objects/spline.o objects/triangle2d.o objects/vector2d.o objects/bspline3d.o objects/frame.o objects/node.o objects/nurbssurface.o objects/quad3d.o objects/quaternion.o objects/segment3d.o objects/triangle3d.o objects/triangulation.o objects/vector3d.o objects/geom_global.o objects/cubicinterpolation.o objects/gaussquadrature.o objects/hanning.o objects/hermiteinterpolation.o objects/mathelem.o objects/matrix.o objects/qrleastsquares.o objects/rungekutta.o objects/sgsmooth.o objects/stream2d.o objects/xfoiltask.o objects/bldata.o objects/blxfoil.o objects/foil.o objects/oppoint.o objects/panel2d.o objects/polar.o objects/splinefoil.o objects/objects2d_globals.o objects/objects2d.o objects/aeroforces.o objects/boatopp.o objects/boatpolar.o objects/opp3d.o objects/planeopp.o objects/polar3d.o objects/spandistribs.o objects/stabderivatives.o objects/wingopp.o objects/objects_global.o objects/objects3d.o objects/fuse.o objects/fuseflatfaces.o objects/fusenurbs.o objects/fuseocc.o objects/fusesections.o objects/fusestl.o objects/fusexfl.o objects/inertia.o objects/part.o objects/plane.o objects/planestl.o objects/planexfl.o objects/surface.o objects/wingsection.o objects/wingxfl.o objects/boat.o objects/sailglobals.o objects/sailobjects.o objects/externalsail.o objects/sail.o objects/sailnurbs.o objects/sailocc.o objects/sailspline.o objects/sailstl.o objects/sailwing.o objects/wingsailsection.o objects/arcspline.o objects/naca4spline.o objects/s7spline.o objects/occ_globals.o objects/occmeshparams.o objects/mesh_globals.o objects/quadmesh.o objects/trimesh.o objects/xflmesh.o objects/gqtriangle.o objects/mctriangle.o objects/panel.o objects/panel3.o objects/panel4.o objects/testpanels.o objects/vortex.o objects/vorton.o objects/edgesplit.o objects/apilog.o objects/fileio.o objects/fl5color.o objects/trace.o objects/units.o objects/utils.o objects/xmlpolarreader.o objects/xmlpolarwriter.o objects/xmlfusereader.o objects/xmlfusewriter.o objects/xml_globals.o objects/xflxmlreader.o objects/xflxmlwriter.o objects/xmlplanereader.o objects/xmlplanewriter.o objects/xmlwingreader.o objects/xmlwingwriter.o objects/xmlxplanereader.o objects/xmlboatreader.o objects/xmlboatwriter.o objects/xmlbtpolarreader.o objects/xmlbtpolarwriter.o objects/xmlsailreader.o objects/xmlsailwriter.o objects/xmlxsailreader.o objects/xmlxsailwriter.o objects/testmatrix.o objects/moc_fileio.o  -F/nix/store/9hbvmhvghxxr6m65842azm0i478gz5cy-qtbase-6.10.2/lib -L/nix/build/nix-21641-2761759191/source/fl5-lib/../XFoil-lib -lXFoil -L/nix/store/fwy1fv2z5xgn8lqlg5g2hmq3nd8875bb-opencascade-occt-7.9.3/lib -llapack -lcblas -lTKBO -lTKBRep -lTKBool -lTKCDF -lTKDESTEP -lTKFillet -lTKG2d -lTKG3d -lTKGeomAlgo -lTKGeomBase -lTKLCAF -lTKMath -lTKMesh -lTKOffset -lTKPrim -lTKShHealing -lTKTopAlgo -lTKXSBase -lTKernel -framework QtCore -framework IOKit -framework DiskArbitration -framework UniformTypeIdentifiers
ld: library not found for -lXFoil
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:733: libfl5-lib.1.0.0.dylib] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-21641-2761759191/source/fl5-lib&#x27;
make: *** [Makefile:81: sub-fl5-lib-make_first] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flow5

---

Error logs: `aarch64-darwin`

flow5
<pre>      _qt_version_tag_6_10_use in planepolar.o
      _qt_version_tag_6_10_use in planepolarext.o
      _qt_version_tag_6_10_use in fl5core.o
      _qt_version_tag_6_10_use in xmlplanepolarreader.o
      _qt_version_tag_6_10_use in xmlplanepolarwriter.o
      _qt_version_tag_6_10_use in boattask.o
      _qt_version_tag_6_10_use in llttask.o
      ...
     (maybe you meant: _qt_version_tag_6_10_use)
  &quot;_sgetrf_&quot;, referenced from:
      PanelAnalysis::LUfactorize() in panelanalysis.o
      matrix::solveLinearSystem(int, float*, int, float*, int) in matrix.o
  &quot;_sgetrs_&quot;, referenced from:
      PanelAnalysis::backSubUnitRHS(double*, double*, double*, double*, double*, double*) in panelanalysis.o
      matrix::solveLinearSystem(int, float*, int, float*, int) in matrix.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:733: libfl5-lib.1.0.0.dylib] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4085-336137682/source/fl5-lib&#x27;
make: *** [Makefile:81: sub-fl5-lib-make_first] Error 2</pre>
