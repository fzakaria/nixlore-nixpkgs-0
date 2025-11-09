From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Sun, 09 Nov 2025 05:45:03 +0000
Message-ID: <458755.c3507551087@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#issuecomment-3507551087
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458755`
Commit: `f3a46097839af662d88be974868d4937950ce211`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- cloudcompare
- colmapWithCuda
- digikam
- hugin
- pcl

  :white_check_mark: 6 packages built:

- colmap
- dartsim
- flann
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- cloudcompare
- colmapWithCuda
- digikam
- hugin
- rtabmap

  :white_check_mark: 6 packages built:

- colmap
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- colmap
- dartsim
- pcl
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 1 package built:

- flann

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- colmap
- dartsim
- pcl
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 1 package built:

- flann

---

Error logs: `x86_64-linux`

hugin
<pre>[ 94%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ImagesTree.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PanoOutputDialog.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/SplitButton.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/GuiLevel.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ImageVariableDialog.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PreviewEditCPTool.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PapywizardImport.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ChangeImageVariableDialog.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/RawImport.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/EditOutputIniDialog.cpp.o
[ 98%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/SelectCropAspectRatioDialog.cpp.o
[ 98%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/BrowseDialog.cpp.o
[ 99%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/GenerateThumbnail.cpp.o
[ 99%] Linking CXX executable hugin
[ 99%] Linking CXX executable hugin_stacker
[ 99%] Built target hugin_stacker
[ 99%] Built target hugin
[100%] Linking CXX executable verdandi
[100%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

pcl
<pre>-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/ml/impl/dt/decision_tree_trainer.hpp
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/ml/impl/ferns/fern_evaluator.hpp
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/ml/impl/ferns/fern_trainer.hpp
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/ml/impl/svm/svm_wrapper.hpp
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib/libpcl_segmentation.so.1.15.1
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib/libpcl_segmentation.so.1.15
-- Set non-toolchain portion of runtime path of &quot;/nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib/libpcl_segmentation.so.1.15.1&quot; to &quot;/nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib&quot;
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib/libpcl_segmentation.so
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/lib/pkgconfig/pcl_segmentation.pc
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/extract_clusters.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/extract_labeled_clusters.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/extract_polygonal_prism_data.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/min_cut_segmentation.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/sac_segmentation.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/seeded_hue_segmentation.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/segment_differences.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/region_growing.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/region_growing_rgb.h
-- Installing: /nix/store/09cw6ash3qzkq44lipmm716nnd58gj3i-pcl-1.15.1/include/pcl-1.15/pcl/segmentation/comparator.h
-- Installing: /nix/store/09cw6as</pre>

---

Error logs: `aarch64-linux`

cloudcompare
<pre>                 from /build/source/libs/qCC_db/include/ccHObject.h:22:
/nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtCore/qstring.h:602:9: note: declared here
  602 |         SkipEmptyParts Q_DECL_ENUMERATOR_DEPRECATED
      |         ^~~~~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:295:89: warning: &#x27;QString::SkipEmptyParts&#x27; is deprecated [-Wdeprecated-declarations]
  295 |                 QStringList valuesStr = matText.simplified().split(QChar(&#x27; &#x27;), QString::SkipEmptyParts);
      |                                                                                         ^~~~~~~~~~~~~~
/nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtCore/qstring.h:602:9: note: declared here
  602 |         SkipEmptyParts Q_DECL_ENUMERATOR_DEPRECATED
      |         ^~~~~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h: In instantiation of &#x27;bool ccGLMatrixTpl&lt;T&gt;::toAsciiFile(QString, int) const [with T = double]&#x27;:
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:343:15:   required from here
  343 |         virtual bool toAsciiFile(QString filename, int precision = 12) const
      |                      ^~~~~~~~~~~
/build/source/libs/qCC_db/include/ccGLMatrixTpl.h:354:117: warning: &#x27;QTextStream&amp; QTextStreamFunctions::endl(QTextStream&amp;)&#x27; is deprecated: Use Qt::endl [-Wdeprecated-declarations]
  354 |                         stream &lt;&lt; m_mat[i] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 4] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 8] &lt;&lt; &quot; &quot; &lt;&lt; m_mat[i + 12] &lt;&lt; endl;
      |                                                                                                                     ^~~~
In file included from /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtCore/QTextStream:1,
                 from /build/source/libs/qCC_db/include/ccGLMatrixTpl.h:28:
/nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/incl</pre>

hugin
<pre>[ 94%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ImagesTree.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PanoOutputDialog.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/SplitButton.cpp.o
[ 95%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/GuiLevel.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ImageVariableDialog.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PreviewEditCPTool.cpp.o
[ 96%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/PapywizardImport.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/ChangeImageVariableDialog.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/RawImport.cpp.o
[ 97%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/EditOutputIniDialog.cpp.o
[ 98%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/SelectCropAspectRatioDialog.cpp.o
[ 98%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/BrowseDialog.cpp.o
[ 99%] Building CXX object src/hugin1/hugin/CMakeFiles/hugin.dir/GenerateThumbnail.cpp.o
[ 99%] Linking CXX executable hugin_stacker
[ 99%] Built target hugin_stacker
[ 99%] Linking CXX executable hugin
[ 99%] Built target hugin
[100%] Linking CXX executable verdandi
[100%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

rtabmap
<pre>      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/build/source/guilib/src/ExportCloudsDialog.cpp:3995:59: warning: possibly dangling reference to a temporary [-Wdangling-reference]
 3995 |                                         const Signature &amp; s = cachedSignatures.find(iter-&gt;first).value();
      |                                                           ^
/build/source/guilib/src/ExportCloudsDialog.cpp:3995:103: note: the temporary was destroyed at the end of the full expression &#x27;(&amp; cachedSignatures)-&gt;QMap&lt;int, rtabmap::Signature&gt;::find(iter.std::_Rb_tree_const_iterator&lt;std::pair&lt;const int, rtabmap::Transform&gt; &gt;::operator-&gt;()-&gt;std::pair&lt;const int, rtabmap::Transform&gt;::first).QMap&lt;int, rtabmap::Signature&gt;::const_iterator::value()&#x27;
 3995 |                                         const Signature &amp; s = cachedSignatures.find(iter-&gt;first).value();
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/build/source/guilib/src/DepthCalibrationDialog.cpp: In member function &#x27;void rtabmap::DepthCalibrationDialog::calibrate(const std::map&lt;int, rtabmap::Transform&gt;&amp;, const QMap&lt;int, rtabmap::Signature&gt;&amp;, const QString&amp;, const rtabmap::ParametersMap&amp;)&#x27;:
/build/source/guilib/src/DepthCalibrationDialog.cpp:230:35: warning: possibly dangling reference to a temporary [-Wdangling-reference]
  230 |                 const Signature &amp; s = cachedSignatures.begin().value();
      |                                   ^
/build/source/guilib/src/DepthCalibrationDialog.cpp:230:69: note: the temporary was destroyed at the end of the full expression &#x27;(&amp; cachedSignatures)-&gt;QMap&lt;int, rtabmap::Signature&gt;::begin().QMap&lt;int, rtabmap::Signature&gt;::const_iterator::value()&#x27;
  230 |                 const Signature &amp; s = cachedSignatures.begin().value();
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
/build/source/guilib/src/DepthCalibrationDialog.cpp:312:59: warning: possibly dangling reference to a temporary [-Wdangling-reference]
  312 |                                         const Signature &amp; s = cachedSignatures.find(iter-&gt;first).value();
      |                                                           ^
/build/source/guilib/src/DepthCalibrationDialog.cpp:312:103: note: the temporary was destroyed at the end of the full expression &#x27;(&amp; cachedSignatures)-&gt;QMap&lt;int, rtabmap::Signature&gt;::find(iter.std::_Rb_tree_const_iterator&lt;std::pair&lt;const int, rtabmap::Transform&gt; &gt;::operator-&gt;()-&gt;std::pair&lt;const int, rtabmap::Transform&gt;::first).QMap&lt;int, rtabmap::Signature&gt;::const_iterator::value()&#x27;
  312 |                                         const Signature &amp; s = cachedSignatures.find(iter-&gt;first).value();
      |                                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~</pre>

---

Error logs: `x86_64-darwin`

colmap
<pre>[ 49%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene.dir/visibility_pyramid.cc.o
[ 50%] Linking CXX static library libcolmap_scene.a
[ 50%] Built target colmap_scene
[ 50%] Building CXX object src/colmap/image/CMakeFiles/colmap_image.dir/line.cc.o
[ 50%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene_camera_test.dir/camera_test.cc.o
[ 51%] Building CXX object src/colmap/image/CMakeFiles/colmap_image.dir/undistortion.cc.o
[ 51%] Linking CXX executable colmap_scene_camera_test
[ 51%] Built target colmap_scene_camera_test
[ 51%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene_correspondence_graph_test.dir/correspondence_graph_test.cc.o
[ 51%] Building CXX object src/colmap/image/CMakeFiles/colmap_image.dir/warp.cc.o
[ 52%] Linking CXX executable colmap_scene_correspondence_graph_test
[ 52%] Built target colmap_scene_correspondence_graph_test
[ 52%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene_database_cache_test.dir/database_cache_test.cc.o
[ 52%] Linking CXX static library libcolmap_image.a
[ 52%] Built target colmap_image
[ 52%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene_database_test.dir/database_test.cc.o
[ 52%] Linking CXX executable colmap_scene_database_cache_test
[ 52%] Built target colmap_scene_database_cache_test
[ 52%] Building CXX object src/colmap/scene/CMakeFiles/colmap_scene_frame_test.dir/frame_test.cc.o
[ 53%] Linking CXX executable colmap_scene_database_test</pre>

dartsim
<pre>[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstrainedGroup.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstraintBase.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstraintSolver.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ContactConstraint.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ContactSurface.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DantzigBoxedLcpSolver.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DantzigLCPSolver.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DynamicJointConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/JointConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/JointCoulombFrictionConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/JointLimitConstraint.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/LCPSolver.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/MimicMotorConstraint.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/PGSLCPSolver.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/PgsBoxedLcpSolver.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ServoMotorConstraint.cpp.o
[ 43%] Building CXX object dart/CMakeFiles/dart.dir/constraint/SoftContactConstraint.cpp.o
[ 45%] Building CXX object dart/CMakeFiles/dart.dir/constraint/WeldJointConstraint.cpp.o
[ 45%] Building CXX object dart/CMakeFiles/dart.dir/simulation/Recording.cpp.o
[ 45%] Building CXX object dart/CMakeFiles/dart.dir/simulation/World.cpp.o</pre>

python312Packages.dartsim
<pre>[ 96%] Linking CXX executable test_Joints
[ 96%] Built target test_Joints
[ 96%] Building CXX object tests/regression/CMakeFiles/test_Issue1193.dir/test_Issue1193.cpp.o
[ 98%] Linking CXX executable test_Dynamics
[ 98%] Linking CXX executable test_SoftDynamics
[ 98%] Built target test_Dynamics
[ 98%] Built target test_SoftDynamics
[ 98%] Linking CXX executable test_Issue1583
[ 98%] Built target test_Issue1583
[ 98%] Linking CXX executable test_World
[ 98%] Linking CXX executable test_Issue1596
[ 98%] Built target test_World
[ 98%] Built target test_Issue1596
[ 98%] Linking CXX executable test_MetaSkeleton
[ 98%] Linking CXX executable test_Skeleton
[ 98%] Built target test_MetaSkeleton
[ 98%] Built target test_Skeleton
[100%] Linking CXX executable test_Issue1624
[100%] Linking CXX executable test_Issue1234
[100%] Built target test_Issue1624</pre>

python313Packages.dartsim
<pre>[ 22%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/MultiSphereConvexHullShape.cpp.o
[ 22%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/Node.cpp.o
[ 22%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PlanarJoint.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PlaneShape.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PointCloudShape.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PointMass.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PrismaticJoint.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/PyramidShape.cpp.o
[ 24%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/ReferentialSkeleton.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/RevoluteJoint.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/ScrewJoint.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/Shape.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/ShapeFrame.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/ShapeNode.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/SharedLibraryIkFast.cpp.o
[ 25%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/SimpleFrame.cpp.o
[ 27%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/Skeleton.cpp.o
[ 27%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/SoftBodyNode.cpp.o
[ 27%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/SoftMeshShape.cpp.o
[ 27%] Building CXX object dart/CMakeFiles/dart.dir/dynamics/SphereShape.cpp.o</pre>

---

Error logs: `aarch64-darwin`

colmap
<pre>-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/include/colmap/thirdparty/PoissonRecon/Geometry.h
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/include/colmap/thirdparty/LSD
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/include/colmap/thirdparty/LSD/lsd.h
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake/FindMetis.cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake/FindCryptoPP.cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake/FindGlog.cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake/FindDependencies.cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/share/colmap/cmake/FindGlew.cmake
-- Installing: /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/bin/colmap
Running phase: qtOwnPathsHook
Running phase: fixupPhase
wrapping Qt applications in /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/bin /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/sbin /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/libexec /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/Applications
wrapping /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/bin/colmap
checking for references to /nix/var/nix/builds/nix-54550-411986611/ in /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio...
patching script interpreter paths in /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio
stripping (with command strip and flags -S) in  /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/lib /nix/store/0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio/bin
Running phase: postPatchMkspecs
post-build-hook: ⚙️ Pushing 1 paths to &quot;default&quot; on &quot;local&quot; (0 already cached, 111 in upstream)...
post-build-hook: ✅ 0xm4hqljq675bwcs5j4j2419mcfsgxdr-colmap-unstable-3.12.5-openimageio (1.32 MiB/s, 5.7% deduplicated)</pre>

dartsim
<pre>[ 66%] Linking CXX shared library ../../../lib/libdart-optimizer-pagmo.dylib
[ 66%] Built target dart-optimizer-pagmo
[ 66%] Building CXX object tests/integration/CMakeFiles/test_Distance.dir/test_Distance.cpp.o
[ 66%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/PackageResourceRetriever.cpp.o
[ 66%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/SkelParser.cpp.o
[ 66%] Linking CXX executable test_Distance
[ 66%] Built target test_Distance
[ 66%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/VskParser.cpp.o
[ 66%] Building CXX object tests/integration/CMakeFiles/test_Raycast.dir/test_Raycast.cpp.o
[ 68%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/XmlHelpers.cpp.o
[ 68%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/mjcf/MjcfParser.cpp.o
[ 68%] Linking CXX executable test_Raycast
[ 68%] Built target test_Raycast
[ 68%] Building CXX object tests/regression/CMakeFiles/test_Issue000Template.dir/test_Issue000Template.cpp.o
[ 68%] Linking CXX executable test_Issue000Template
[ 68%] Built target test_Issue000Template
[ 68%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/mjcf/detail/Asset.cpp.o
[ 68%] Building CXX object tests/regression/CMakeFiles/test_Issue1243.dir/test_Issue1243.cpp.o
[ 68%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/mjcf/detail/Body.cpp.o
[ 68%] Building CXX object dart/utils/CMakeFiles/dart-utils.dir/mjcf/detail/BodyAttributes.cpp.o</pre>

pcl
<pre>[ 18%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_cone.cpp.o
[ 18%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_line.cpp.o
[ 18%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_parallel_line.cpp.o
[ 19%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_stick.cpp.o
[ 19%] Building CXX object surface/CMakeFiles/pcl_surface.dir/src/marching_cubes_rbf.cpp.o
[ 19%] Building CXX object surface/CMakeFiles/pcl_surface.dir/src/bilateral_upsampling.cpp.o
[ 20%] Building CXX object visualization/CMakeFiles/pcl_visualization.dir/src/point_picking_event.cpp.o
[ 20%] Building CXX object visualization/CMakeFiles/pcl_visualization.dir/src/interactor_style.cpp.o
[ 20%] Building CXX object surface/CMakeFiles/pcl_surface.dir/src/mls.cpp.o
[ 20%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_normal_parallel_plane.cpp.o
[ 20%] Building CXX object visualization/CMakeFiles/pcl_visualization.dir/src/point_cloud_handlers.cpp.o
[ 20%] Building CXX object stereo/CMakeFiles/pcl_stereo.dir/src/stereo_grabber.cpp.o
[ 21%] Building CXX object stereo/CMakeFiles/pcl_stereo.dir/src/stereo_matching.cpp.o
[ 21%] Building CXX object visualization/CMakeFiles/pcl_visualization.dir/src/pcl_visualizer.cpp.o
[ 21%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_normal_plane.cpp.o
[ 22%] Building CXX object surface/CMakeFiles/pcl_surface.dir/src/organized_fast_mesh.cpp.o
[ 22%] Building CXX object sample_consensus/CMakeFiles/pcl_sample_consensus.dir/src/sac_model_normal_sphere.cpp.o
[ 22%] Building CXX object tools/CMakeFiles/pcl_pcd2ply.dir/pcd2ply.cpp.o
[ 22%] Building CXX object tools/CMakeFiles/pcl_ply2pcd.dir/ply2pcd.cpp.o
[ 22%] Building CXX object tools/CMakeFiles/pcl_xyz2pcd.dir/xyz2pcd.cpp.o</pre>

python312Packages.dartsim
<pre>[ 38%] Building CXX object dart/CMakeFiles/dart.dir/constraint/BoxedLcpConstraintSolver.cpp.o
[ 38%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstrainedGroup.cpp.o
[ 38%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstraintBase.cpp.o
[ 38%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ConstraintSolver.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ContactConstraint.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ContactSurface.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DantzigBoxedLcpSolver.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DantzigLCPSolver.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/DynamicJointConstraint.cpp.o
[ 40%] Building CXX object dart/CMakeFiles/dart.dir/constraint/JointConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/co[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/PGSLCPSolver.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/MimicMotorConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/ServoMotorConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/PgsBoxedLcpSolver.cpp.o
nstraint/JointCoulombFrictionConstraint.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/LCPSolver.cpp.o
[ 44%] Building CXX object dart/CMakeFiles/dart.dir/constraint/SoftContactConstraint.cpp.o
[ 44%] Building CXX object dart/CMakeFiles/dart.dir/constraint/WeldJointConstraint.cpp.o
[ 44%] Building CXX object dart/CMakeFiles/dart.dir/simulation/Recording.cpp.o
[ 42%] Building CXX object dart/CMakeFiles/dart.dir/constraint/JointLimitConstraint.cpp.o</pre>

python313Packages.dartsim
<pre>[ 86%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/JacobianNode.cpp.o
[ 86%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/Joint.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/Linkage.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/MetaSkeleton.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/Node.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/PlanarJoint.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/PrismaticJoint.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/ReferentialSkeleton.cpp.o
[ 87%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/RevoluteJoint.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/ScrewJoint.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/Shape.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/ShapeFrame.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/ShapeNode.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/SimpleFrame.cpp.o
[ 89%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/Skeleton.cpp.o
[ 91%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/TranslationalJoint.cpp.o
[ 91%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/TranslationalJoint2D.cpp.o
[ 91%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/UniversalJoint.cpp.o
[ 91%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/WeldJoint.cpp.o
[ 91%] Building CXX object python/dartpy/CMakeFiles/dartpy.dir/dynamics/ZeroDofJoint.cpp.o</pre>
