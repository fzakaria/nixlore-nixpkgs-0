From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/development: fix typos
Date: Wed, 05 Aug 2026 04:34:13 +0000
Message-ID: <549385.patch.f82dc8ebe9d6@nixpkgs.nixlore.dev>
In-Reply-To: <549385@nixpkgs.nixlore.dev>
References: <549385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549385/commits/f82dc8ebe9d6e4c3bd65ab162d62ba566f39066c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/compilers/gambit/build.nix                   | 2 +-
 pkgs/development/compilers/ghc/common-make-native-bignum.nix  | 2 +-
 pkgs/development/compilers/swift/swiftpm/default.nix          | 2 +-
 pkgs/development/cuda-modules/_cuda/default.nix               | 2 +-
 pkgs/development/cuda-modules/_cuda/lib/assertions.nix        | 2 +-
 pkgs/development/cuda-modules/aliases.nix                     | 2 +-
 pkgs/development/cuda-modules/buildRedist/default.nix         | 4 ++--
 pkgs/development/cuda-modules/packages/cudnn.nix              | 4 ++--
 pkgs/development/cuda-modules/packages/libnvshmem.nix         | 2 +-
 .../interpreters/python/hooks/pypa-build-hook-test.nix        | 2 +-
 pkgs/development/interpreters/python/wrapper.nix              | 2 +-
 pkgs/development/libraries/boost/generic.nix                  | 2 +-
 pkgs/development/libraries/ffmpeg/generic.nix                 | 2 +-
 .../development/libraries/libqaccessibilityclient/default.nix | 2 +-
 pkgs/development/libraries/ncurses/default.nix                | 2 +-
 pkgs/development/libraries/nvidia-vaapi-driver/default.nix    | 2 +-
 pkgs/development/libraries/vtk/generic.nix                    | 2 +-
 pkgs/development/mobile/androidenv/update.rb                  | 2 +-
 pkgs/development/ocaml-modules/b0/default.nix                 | 2 +-
 pkgs/development/ocaml-modules/dream/default.nix              | 2 +-
 pkgs/development/ocaml-modules/hex/default.nix                | 2 +-
 pkgs/development/ocaml-modules/ipaddr/sexp.nix                | 2 +-
 pkgs/development/ocaml-modules/toml/default.nix               | 2 +-
 pkgs/development/octave-modules/image-acquisition/default.nix | 2 +-
 pkgs/development/python-modules/aeidon/default.nix            | 2 +-
 pkgs/development/python-modules/aiobtclientrpc/default.nix    | 2 +-
 pkgs/development/python-modules/aiocsv/default.nix            | 2 +-
 pkgs/development/python-modules/aioesphomeapi/default.nix     | 2 +-
 pkgs/development/python-modules/aioimmich/default.nix         | 2 +-
 pkgs/development/python-modules/aioopenssl/default.nix        | 2 +-
 pkgs/development/python-modules/aiopulse/default.nix          | 2 +-
 pkgs/development/python-modules/amqp/default.nix              | 2 +-
 pkgs/development/python-modules/apex/default.nix              | 2 +-
 pkgs/development/python-modules/argh/default.nix              | 2 +-
 pkgs/development/python-modules/atopile/default.nix           | 2 +-
 pkgs/development/python-modules/azure-mgmt-dns/default.nix    | 2 +-
 pkgs/development/python-modules/bytewax/default.nix           | 2 +-
 pkgs/development/python-modules/celery/default.nix            | 2 +-
 pkgs/development/python-modules/cffi/default.nix              | 2 +-
 pkgs/development/python-modules/compressai/default.nix        | 2 +-
 pkgs/development/python-modules/curvefitgui/default.nix       | 2 +-
 pkgs/development/python-modules/cyipopt/default.nix           | 2 +-
 pkgs/development/python-modules/django-ckeditor/default.nix   | 4 ++--
 pkgs/development/python-modules/django-weasyprint/default.nix | 2 +-
 pkgs/development/python-modules/djmail/default.nix            | 2 +-
 pkgs/development/python-modules/emmiai-noether/default.nix    | 2 +-
 pkgs/development/python-modules/events/default.nix            | 2 +-
 .../python-modules/flask-session-captcha/default.nix          | 2 +-
 pkgs/development/python-modules/gfal2-util/default.nix        | 2 +-
 pkgs/development/python-modules/gotailwind/default.nix        | 2 +-
 pkgs/development/python-modules/hebg/default.nix              | 2 +-
 pkgs/development/python-modules/highctidh/default.nix         | 2 +-
 pkgs/development/python-modules/imantics/default.nix          | 2 +-
 pkgs/development/python-modules/jieba/default.nix             | 2 +-
 pkgs/development/python-modules/kanalizer/default.nix         | 2 +-
 pkgs/development/python-modules/laspy/default.nix             | 2 +-
 pkgs/development/python-modules/libpass/default.nix           | 2 +-
 .../python-modules/licomp-oslc-handbook/default.nix           | 2 +-
 pkgs/development/python-modules/lupa/default.nix              | 2 +-
 pkgs/development/python-modules/matrix-nio/default.nix        | 2 +-
 pkgs/development/python-modules/meson-python/default.nix      | 2 +-
 pkgs/development/python-modules/mpi4py/default.nix            | 2 +-
 pkgs/development/python-modules/mypy/default.nix              | 2 +-
 pkgs/development/python-modules/ofxclient/default.nix         | 2 +-
 pkgs/development/python-modules/onnxruntime/default.nix       | 2 +-
 pkgs/development/python-modules/outlines/default.nix          | 4 ++--
 pkgs/development/python-modules/paddleocr/default.nix         | 2 +-
 pkgs/development/python-modules/paramax/default.nix           | 2 +-
 pkgs/development/python-modules/pijuice/default.nix           | 2 +-
 pkgs/development/python-modules/piper-phonemize/default.nix   | 2 +-
 pkgs/development/python-modules/pkginfo/default.nix           | 2 +-
 pkgs/development/python-modules/plotly/default.nix            | 2 +-
 pkgs/development/python-modules/port-for/default.nix          | 2 +-
 pkgs/development/python-modules/proxy-tools/default.nix       | 2 +-
 pkgs/development/python-modules/psutil/default.nix            | 2 +-
 pkgs/development/python-modules/pyclip/default.nix            | 2 +-
 pkgs/development/python-modules/pyezvizapi/default.nix        | 2 +-
 pkgs/development/python-modules/pynmea2/default.nix           | 2 +-
 pkgs/development/python-modules/pypoolstation/default.nix     | 2 +-
 pkgs/development/python-modules/pypubsub/default.nix          | 2 +-
 pkgs/development/python-modules/pyqt/5.x.nix                  | 2 +-
 pkgs/development/python-modules/pyqt/6.x.nix                  | 2 +-
 pkgs/development/python-modules/pyqt3d/default.nix            | 2 +-
 pkgs/development/python-modules/pyqt6-charts/default.nix      | 2 +-
 pkgs/development/python-modules/pyqt6-webengine/default.nix   | 2 +-
 pkgs/development/python-modules/pyqtchart/default.nix         | 2 +-
 .../python-modules/pyqtdatavisualization/default.nix          | 2 +-
 .../python-modules/pytest-docker-tools/default.nix            | 2 +-
 pkgs/development/python-modules/python-arango/default.nix     | 2 +-
 pkgs/development/python-modules/python-decouple/default.nix   | 2 +-
 pkgs/development/python-modules/python-pooldose/default.nix   | 2 +-
 pkgs/development/python-modules/python-vipaccess/default.nix  | 2 +-
 pkgs/development/python-modules/python-xbox/default.nix       | 2 +-
 pkgs/development/python-modules/python3-gnutls/default.nix    | 2 +-
 pkgs/development/python-modules/regional/default.nix          | 2 +-
 pkgs/development/python-modules/rendercanvas/default.nix      | 2 +-
 pkgs/development/python-modules/rnginline/default.nix         | 2 +-
 pkgs/development/python-modules/rokuecp/default.nix           | 2 +-
 pkgs/development/python-modules/scancode-toolkit/default.nix  | 2 +-
 pkgs/development/python-modules/scanpy/default.nix            | 2 +-
 pkgs/development/python-modules/seedir/default.nix            | 2 +-
 .../python-modules/snakemake-storage-plugin-http/default.nix  | 2 +-
 pkgs/development/python-modules/templateflow/default.nix      | 2 +-
 pkgs/development/python-modules/tiledb/default.nix            | 2 +-
 pkgs/development/python-modules/torch-cluster/default.nix     | 2 +-
 pkgs/development/python-modules/torchlibrosa/default.nix      | 2 +-
 pkgs/development/python-modules/torchrl/default.nix           | 2 +-
 pkgs/development/python-modules/torchsnapshot/default.nix     | 2 +-
 .../development/python-modules/transformer-engine/default.nix | 2 +-
 pkgs/development/python-modules/usb-devices/default.nix       | 2 +-
 pkgs/development/python-modules/wandb/default.nix             | 2 +-
 pkgs/development/python-modules/wcmatch/default.nix           | 2 +-
 pkgs/development/tools/build-managers/gradle/default.nix      | 4 ++--
 pkgs/development/tools/electron/binary/update.py              | 2 +-
 pkgs/development/tools/electron/update.py                     | 2 +-
 pkgs/development/tools/prospector/setoptconf.nix              | 2 +-
 116 files changed, 121 insertions(+), 121 deletions(-)

diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
index 3bd9307d2abc..85b87e3c8f78 100644
--- a/pkgs/development/compilers/gambit/build.nix
+++ b/pkgs/development/compilers/gambit/build.nix
@@ -98,7 +98,7 @@ gccStdenv.mkDerivation rec {
     # "--enable-march=native" # Nope, makes it not work on machines older than the builder
   ]
   ++ gambit-params.extraOptions
-  # TODO: pick an appropriate architecture to optimize on on x86-64?
+  # TODO: pick an appropriate architecture to optimize on x86-64?
   # https://gcc.gnu.org/onlinedocs/gcc-4.8.4/gcc/i386-and-x86-64-Options.html#i386-and-x86-64-Options
   # ++ lib.optional pkgs.stdenv.hostPlatform.isx86_64 "--enable-march=core-avx2"
   # Do not enable poll on darwin due to https://github.com/gambit/gambit/issues/498
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 66925f9613ac..80f651a912f2 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -325,7 +325,7 @@ stdenv.mkDerivation (
     # This causes GHC to fail compilation on mach-o platforms ever since we upgraded to
     # LLVM 19.
     #
-    # clang compiles the same file without issues whithout the roundtrip via assembly. Thus,
+    # clang compiles the same file without issues without the roundtrip via assembly. Thus,
     # the solution is to backport those changes from GHC 9.6 that skip the intermediate
     # assembly step.
     #
diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index 11faafb81ff2..e6858f08cf18 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -384,7 +384,7 @@ let
     postInstall = cmakeGlue.SwiftCertificates;
   };
 
-  # Build a bootrapping swiftpm using CMake.
+  # Build a bootstrapping swiftpm using CMake.
   swiftpm-bootstrap = mkBootstrapDerivation (
     commonAttrs
     // {
diff --git a/pkgs/development/cuda-modules/_cuda/default.nix b/pkgs/development/cuda-modules/_cuda/default.nix
index 9f7fe75ecfa5..a5fe4e5fea03 100644
--- a/pkgs/development/cuda-modules/_cuda/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/default.nix
@@ -5,7 +5,7 @@
 #
 # Since this attribute set is used to construct the CUDA package sets, it must exist outside the fixed point of the
 # package sets. Make these attributes available directly in the package set construction could cause confusion if
-# users override the attribute set with the expection that changes will be reflected in the enclosing CUDA package
+# users override the attribute set with the expectation that changes will be reflected in the enclosing CUDA package
 # set. To avoid this, we declare `_cuda` and inherit its members here, at top-level. (This also allows us to benefit
 # from import caching, as it should be evaluated once per system, rather than per-system and CUDA package set.)
 
diff --git a/pkgs/development/cuda-modules/_cuda/lib/assertions.nix b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
index f4413b28e4f3..3f2cc897fc54 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/assertions.nix
@@ -79,7 +79,7 @@
 
     Most commonly used in overrides files on a callPackage-provided attribute set of packages.
 
-    NOTE: We typically use platfromAssertions instead of brokenAssertions because the presence of packages set to null
+    NOTE: We typically use platformAssertions instead of brokenAssertions because the presence of packages set to null
     means evaluation will fail if package attributes are accessed without checking for null first. OfBorg evaluation
     sets allowBroken to true, which means we can't rely on brokenAssertions to prevent evaluation of a package with
     missing dependencies.
diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
index ee04e21e3ed9..df3832ef952c 100644
--- a/pkgs/development/cuda-modules/aliases.nix
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -11,7 +11,7 @@ builtins.mapAttrs mkRenamed {
   # A comment to prevent empty { } from collapsing into a single line
 
   # NVIDIA renamed cuda_cccl to cccl in CUDA 13.3.
-  # For the sake of simplicity, we updated the attrname tree-wide, accross all cudaPackages version.
+  # For the sake of simplicity, we updated the attrname tree-wide, across all cudaPackages version.
   cuda_cccl = {
     path = "cccl";
     package = final.cccl;
diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index e04ca914ad9d..a195a5c7e9ea 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -164,7 +164,7 @@ extendMkDerivation {
         "stubs"
       ],
 
-      # Traversed in the order of the outputs speficied in outputs;
+      # Traversed in the order of the outputs specified in outputs;
       # entries are skipped if they don't exist in outputs.
       # NOTE: The nil LSP gets angry if we do not parenthesize the default attrset.
       outputToPatterns ? {
@@ -375,7 +375,7 @@ extendMkDerivation {
         # outputNameVarFallbacks!
         inherit expectedOutputs;
 
-        # Traversed in the order of the outputs speficied in outputs;
+        # Traversed in the order of the outputs specified in outputs;
         # entries are skipped if they don't exist in outputs.
         inherit outputToPatterns;
 
diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
index 594b94daa414..91aaeec673e4 100644
--- a/pkgs/development/cuda-modules/packages/cudnn.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn.nix
@@ -28,7 +28,7 @@ buildRedist (
     ];
 
     buildInputs = [
-      # NOTE: Verions of CUDNN after 9.0 no longer depend on libcublas:
+      # NOTE: Versions of CUDNN after 9.0 no longer depend on libcublas:
       # https://docs.nvidia.com/deeplearning/cudnn/latest/release-notes.html?highlight=cublas#cudnn-9-0-0
       # However, NVIDIA only provides libcublasLT via the libcublas package.
       (lib.getLib libcublas)
@@ -50,7 +50,7 @@ buildRedist (
     ];
 
     # NOTE:
-    #   With cuDNN forward compatiblity, all non-natively supported compute capabilities JIT compile PTX kernels.
+    #   With cuDNN forward compatibility, all non-natively supported compute capabilities JIT compile PTX kernels.
     #
     #   While this is sub-optimal and we should warn the user and encourage them to use a newer version of cuDNN, we
     #   have no clean mechanism by which we can warn the user, or allow silencing such a warning if the use of an
diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
index 88aef3aee66b..ef5129f6275e 100644
--- a/pkgs/development/cuda-modules/packages/libnvshmem.nix
+++ b/pkgs/development/cuda-modules/packages/libnvshmem.nix
@@ -195,7 +195,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     };
 
     brokenAssertions = [
-      # CUDA pre-11.7 yeilds macro/type errors in src/include/internal/host_transport/cudawrap.h.
+      # CUDA pre-11.7 yields macro/type errors in src/include/internal/host_transport/cudawrap.h.
       {
         message = "NVSHMEM does not support CUDA releases earlier than 11.7 (found ${cudaMajorMinorVersion})";
         assertion = cudaAtLeast "11.7";
diff --git a/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix b/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix
index 9a9fea7bce05..a7991c2436f0 100644
--- a/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix
+++ b/pkgs/development/interpreters/python/hooks/pypa-build-hook-test.nix
@@ -17,7 +17,7 @@
         touch $out/src/my_project/__init__.py
       '';
     in
-    # this build must never triger conflicts
+    # this build must never trigger conflicts
     pythonOnBuildForHost.pkgs.buildPythonPackage {
       pname = "dont-propagate-conflicting-deps";
       version = "0.0.0";
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 2f901232c1ec..9ec9440bb69f 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -5,7 +5,7 @@
   runCommand,
   makeBinaryWrapper,
 
-  # manually pased
+  # manually passed
   python,
   requiredPythonModules,
 
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2c5bcf0c7c0e..f19bf0ebf689 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation {
         url = "https://www.boost.org/patches/1_80_0/0005-config-libcpp15.patch";
         hash = "sha256-ULFMzKphv70unvPZ3o4vSP/01/xbSM9a2TlIV67eXDQ=";
       })
-      # This fixes another ill-formed contant expressions issue flagged by clang 16.
+      # This fixes another ill-formed constant expressions issue flagged by clang 16.
       (fetchpatch {
         url = "https://github.com/boostorg/numeric_conversion/commit/50a1eae942effb0a9b90724323ef8f2a67e7984a.patch";
         relative = "include";
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 0ed318939295..45bf662f2d07 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -43,7 +43,7 @@
   fetchpatch2,
 
   # Feature flags
-  withAlsa ? withHeadlessDeps && stdenv.hostPlatform.isLinux, # Alsa in/output supporT
+  withAlsa ? withHeadlessDeps && stdenv.hostPlatform.isLinux, # Alsa in/output support
   withAmf ? withHeadlessDeps && lib.meta.availableOn stdenv.hostPlatform amf, # AMD Media Framework video encoding
   withAom ? withHeadlessDeps, # AV1 reference encoder
   withAribb24 ? withFullDeps, # ARIB text and caption decoding
diff --git a/pkgs/development/libraries/libqaccessibilityclient/default.nix b/pkgs/development/libraries/libqaccessibilityclient/default.nix
index d0901b6e5c24..e13a6ce1a284 100644
--- a/pkgs/development/libraries/libqaccessibilityclient/default.nix
+++ b/pkgs/development/libraries/libqaccessibilityclient/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   meta = {
-    description = "Accessibilty tools helper library, used e.g. by screen readers";
+    description = "Accessibility tools helper library, used e.g. by screen readers";
     homepage = "https://github.com/KDE/libqaccessibilityclient";
     maintainers = with lib.maintainers; [ artturin ];
     license = with lib.licenses; [
diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 5055401e15fc..55e6621ac4c1 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -179,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
       suffix="$(awk -F': ' 'f{print $3; f=0} /default library suffix/{f=1}' config.log)"
     ''
     # When building a wide-character (Unicode) build, create backward
-    # compatibility links from the the "normal" libraries to the
+    # compatibility links from the "normal" libraries to the
     # wide-character libraries (e.g. libncurses.so to libncursesw.so).
     + lib.optionalString unicodeSupport ''
       libs="$(ls $dev/lib/pkgconfig | tr ' ' '\n' | sed "s,\(.*\)$suffix\.pc,\1,g")"
diff --git a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
index d6f60945c814..d5ad58fa063a 100644
--- a/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
+++ b/pkgs/development/libraries/nvidia-vaapi-driver/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://github.com/elFarto/nvidia-vaapi-driver";
-    description = "VA-API implemention using NVIDIA's NVDEC";
+    description = "VA-API implementation using NVIDIA's NVDEC";
     changelog = "https://github.com/elFarto/nvidia-vaapi-driver/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nickcao ];
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 0028af291ca3..86db4fdc726b 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -222,7 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
   ]
   ++ lib.optionals withQt6 [ qt6.qttools ]
-  # create meta package providing dist-info for python3Pacakges.vtk that common cmake build does not do
+  # create meta package providing dist-info for python3Packages.vtk that common cmake build does not do
   ++ lib.optionals pythonSupport [
     (python3Packages.mkPythonMetaPackage {
       inherit (finalAttrs) pname version meta;
diff --git a/pkgs/development/mobile/androidenv/update.rb b/pkgs/development/mobile/androidenv/update.rb
index e2d33b2e47ae..219f94f0e0d1 100755
--- a/pkgs/development/mobile/androidenv/update.rb
+++ b/pkgs/development/mobile/androidenv/update.rb
@@ -442,7 +442,7 @@ def parse_addon_xml doc
   [licenses, addons, extras]
 end
 
-# Make the clean diff by always sorting the result before puting it in the stdout.
+# Make the clean diff by always sorting the result before putting it in the stdout.
 def sort_recursively value
   if value.is_a?(Hash)
     Hash[
diff --git a/pkgs/development/ocaml-modules/b0/default.nix b/pkgs/development/ocaml-modules/b0/default.nix
index dccc2abde3ca..5d59f29062c8 100644
--- a/pkgs/development/ocaml-modules/b0/default.nix
+++ b/pkgs/development/ocaml-modules/b0/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       * Software configuration, build and testing.
       * Source and binary deployments.
       * Software life-cycle procedures.
-      B0 also provides the B00 build library which provides abitrary build
+      B0 also provides the B00 build library which provides arbitrary build
       abstraction with reliable and efficient incremental rebuilds. The B00
       library can be – and has been – used on its own to devise domain specific
       build systems.
diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
index 957636bc9b62..742d17703f62 100644
--- a/pkgs/development/ocaml-modules/dream/default.nix
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -22,7 +22,7 @@
   unstrctrd,
   uri,
   yojson,
-  # for mirage-crypro-rng-lwt 1.2.0
+  # for mirage-crypto-rng-lwt 1.2.0
   # It is removed from mirage-crypto 2.1.0 now.
   fetchurl,
   duration,
diff --git a/pkgs/development/ocaml-modules/hex/default.nix b/pkgs/development/ocaml-modules/hex/default.nix
index b6cc694d578c..ca7039c300dc 100644
--- a/pkgs/development/ocaml-modules/hex/default.nix
+++ b/pkgs/development/ocaml-modules/hex/default.nix
@@ -21,7 +21,7 @@ buildDunePackage (finalAttrs: {
   doCheck = true;
 
   meta = {
-    description = "Mininal OCaml library providing hexadecimal converters";
+    description = "Minimal OCaml library providing hexadecimal converters";
     homepage = "https://github.com/mirage/ocaml-hex";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ vbgl ];
diff --git a/pkgs/development/ocaml-modules/ipaddr/sexp.nix b/pkgs/development/ocaml-modules/ipaddr/sexp.nix
index 73efb521024d..b03817f6df2d 100644
--- a/pkgs/development/ocaml-modules/ipaddr/sexp.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/sexp.nix
@@ -23,6 +23,6 @@ buildDunePackage {
   doCheck = true;
 
   meta = ipaddr.meta // {
-    description = "Library for manipulation of IP address representations usnig sexp";
+    description = "Library for manipulation of IP address representations using sexp";
   };
 }
diff --git a/pkgs/development/ocaml-modules/toml/default.nix b/pkgs/development/ocaml-modules/toml/default.nix
index 2f7f9b547e06..b7288183b8fa 100644
--- a/pkgs/development/ocaml-modules/toml/default.nix
+++ b/pkgs/development/ocaml-modules/toml/default.nix
@@ -23,7 +23,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [ iso8601 ];
 
   meta = {
-    description = "Implementation in OCaml of the Toml minimal langage";
+    description = "Implementation in OCaml of the Toml minimal language";
     homepage = "http://ocaml-toml.github.io/To.ml";
     license = lib.licenses.lgpl3;
     maintainers = [ lib.maintainers.vbgl ];
diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
index 183812b174c4..bebbcc139378 100644
--- a/pkgs/development/octave-modules/image-acquisition/default.nix
+++ b/pkgs/development/octave-modules/image-acquisition/default.nix
@@ -39,7 +39,7 @@ buildOctavePackage rec {
     maintainers = with lib.maintainers; [ ravenjoad ];
     description = "Functions to capture images from connected devices";
     longDescription = ''
-      The Octave-forge Image Aquisition package provides functions to
+      The Octave-forge Image Acquisition package provides functions to
       capture images from connected devices. Currently only v4l2 is supported.
     '';
   };
diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
index d490459d4a0b..a57e576afce8 100644
--- a/pkgs/development/python-modules/aeidon/default.nix
+++ b/pkgs/development/python-modules/aeidon/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/otsaloma/gaupol/releases/tag/${version}";
-    description = "Reading, writing and manipulationg text-based subtitle files";
+    description = "Reading, writing and manipulating text-based subtitle files";
     homepage = "https://github.com/otsaloma/gaupol";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ erictapen ];
diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
index 631e1cabbb24..e57fbcf73628 100644
--- a/pkgs/development/python-modules/aiobtclientrpc/default.nix
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   patches = [
-    # compatibility with python3.14: fix retrival of non-running event loop
+    # compatibility with python3.14: fix retrieval of non-running event loop
     (fetchpatch {
       url = "https://codeberg.org/plotski/aiobtclientrpc/commit/1328e281d28f17c9b2c092539b4ab7402f1082b3.patch";
       hash = "sha256-ixHyG/w2h7tkaVYxmvpInfNW4AxVTn4Bflztzt1TOwM=";
diff --git a/pkgs/development/python-modules/aiocsv/default.nix b/pkgs/development/python-modules/aiocsv/default.nix
index 3d2e12e7698b..733d9489835b 100644
--- a/pkgs/development/python-modules/aiocsv/default.nix
+++ b/pkgs/development/python-modules/aiocsv/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Library for for asynchronous CSV reading/writing";
+    description = "Library for asynchronous CSV reading/writing";
     homepage = "https://github.com/MKuranowski/aiocsv";
     changelog = "https://github.com/MKuranowski/aiocsv/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index d9b3cbd666aa..d1e903d25bb1 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   # Lack of network sandboxing leads to conflicting listeners when testing
-  # this package e.g. in nixpkgs-review on the two suppoted python package sets.
+  # this package e.g. in nixpkgs-review on the two supported python package sets.
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/aioimmich/default.nix b/pkgs/development/python-modules/aioimmich/default.nix
index f7b2d1d51d22..4c469bd1e42b 100644
--- a/pkgs/development/python-modules/aioimmich/default.nix
+++ b/pkgs/development/python-modules/aioimmich/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/mib1185/aioimmich/releases/tag/${src.tag}";
-    description = "Asynchronous library to fetch albums and assests from immich";
+    description = "Asynchronous library to fetch albums and assets from immich";
     homepage = "https://github.com/mib1185/aioimmich";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
index 2079742d0e93..8e43f0ea0321 100644
--- a/pkgs/development/python-modules/aioopenssl/default.nix
+++ b/pkgs/development/python-modules/aioopenssl/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   patches = [
-    # compatibility with python3.14: set a asyncio event loop for the unit tetsts
+    # compatibility with python3.14: set a asyncio event loop for the unit tests
     (fetchpatch {
       name = "fix-asyncio-event-loop.patch";
       url = "https://github.com/theobori/aioopenssl/commit/47b1a1e5593fd8c3f4dedcdbc68c17e83d5c88ec.patch";
diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index 0917f774fe14..293bcb195ccc 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     longDescription = ''
       The Rollease Acmeda Pulse Hub is a WiFi hub that communicates with
       Rollease Acmeda Automate roller blinds via a proprietary RF protocol.
-      This module communicates over a local area network using a propriatery
+      This module communicates over a local area network using a proprietary
       binary protocol to issues commands to the Pulse Hub.
     '';
     homepage = "https://github.com/atmurray/aiopulse";
diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
index 6b7dce2095ad..05c186c99952 100644
--- a/pkgs/development/python-modules/amqp/default.nix
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "amqp" ];
 
   meta = {
-    description = "Python client for the Advanced Message Queuing Procotol (AMQP). This is a fork of amqplib which is maintained by the Celery project";
+    description = "Python client for the Advanced Message Queuing Protocol (AMQP). This is a fork of amqplib which is maintained by the Celery project";
     homepage = "https://github.com/celery/py-amqp";
     changelog = "https://github.com/celery/py-amqp/releases/tag/v${version}";
     license = lib.licenses.bsd3;
diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
index 3e090f5b433e..d5a848739967 100644
--- a/pkgs/development/python-modules/apex/default.nix
+++ b/pkgs/development/python-modules/apex/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     #   error: ‘throw_if’ is not a member of ‘cudnn_frontend’
     ./fix-cudnn-frontend-compat.patch
 
-    # By default apex's setup.py will taget all capabilities instead of using TORCH_CUDA_ARCH_LIST
+    # By default apex's setup.py will target all capabilities instead of using TORCH_CUDA_ARCH_LIST
     # This result in the build failing on recent versions of CUDA.
     # Instead, use TORCH_CUDA_ARCH_LIST as the source of truth for selecting capabilities
     ./fix-cuda-capabilities-selection.patch
diff --git a/pkgs/development/python-modules/argh/default.nix b/pkgs/development/python-modules/argh/default.nix
index d2fee605d42c..7ff4d658370f 100644
--- a/pkgs/development/python-modules/argh/default.nix
+++ b/pkgs/development/python-modules/argh/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   patches = [
     # python3.14 introduced a breaking change which caused a test to fail. A
-    # fix has been commited upstream in a pull request by the author, but has
+    # fix has been committed upstream in a pull request by the author, but has
     # since been kept unmerged
     # https://github.com/neithere/argh/pull/240
     ./pr240-699568ad-06-01-2025-test_integration.patch
diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index af509cd4c50a..9d39e7dbb61b 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -176,7 +176,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   disabledTestPaths = [
-    # timouts
+    # timeouts
     "test/test_cli.py"
     "test/cli/test_packages.py"
     "test/end_to_end/test_net_naming.py"
diff --git a/pkgs/development/python-modules/azure-mgmt-dns/default.nix b/pkgs/development/python-modules/azure-mgmt-dns/default.nix
index 4f8351cf756c..4106a8471928 100644
--- a/pkgs/development/python-modules/azure-mgmt-dns/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-dns/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  # this is still needed for when the version is overrided
+  # this is still needed for when the version is overridden
   pythonNamespaces = [ "azure.mgmt" ];
 
   # Tests are only available in the mono-repo
diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index fe984f43063c..37dea5088b6d 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -95,7 +95,7 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # dependens on an old myst-docutils version
+    # depends on an old myst-docutils version
     "docs"
   ];
 
diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 0f6863e1fd00..fd5592983cf3 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -181,7 +181,7 @@ buildPythonPackage (finalAttrs: {
     "test_stamping_headers_in_options"
     "test_stamping_with_replace"
     # pymongo api compat
-    # TypeError: InvalidDocument.__init__() missing 1 required positional argumen...
+    # TypeError: InvalidDocument.__init__() missing 1 required positional argument...
     "test_store_result"
     "test_store_result_with_request"
 
diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 39c0aed75292..435ebfd32491 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   doCheck = !(stdenv.hostPlatform.isMusl || stdenv.hostPlatform.useLLVM or false);
 
   disabledTests = [
-    # parse errror
+    # parse error
     "test_dont_remove_comment_in_line_directives"
     "test_multiple_line_directives"
     "test_commented_line_directive"
diff --git a/pkgs/development/python-modules/compressai/default.nix b/pkgs/development/python-modules/compressai/default.nix
index e56ce6e7f05c..e101e6c4181d 100644
--- a/pkgs/development/python-modules/compressai/default.nix
+++ b/pkgs/development/python-modules/compressai/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage (finalAttrs: {
     "compressai._CXX"
   ];
 
-  # We have to delete the source because otherwise it is used intead the installed package.
+  # We have to delete the source because otherwise it is used instead the installed package.
   preCheck = ''
     rm -rf compressai
   '';
diff --git a/pkgs/development/python-modules/curvefitgui/default.nix b/pkgs/development/python-modules/curvefitgui/default.nix
index 29502f64e95c..e9e32425e511 100644
--- a/pkgs/development/python-modules/curvefitgui/default.nix
+++ b/pkgs/development/python-modules/curvefitgui/default.nix
@@ -6,7 +6,7 @@
   # build-system
   setuptools,
 
-  # depedencies
+  # dependencies
   numpy,
   scipy,
   pyqt5,
diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
index 80035f189809..45dd1a6f48cf 100644
--- a/pkgs/development/python-modules/cyipopt/default.nix
+++ b/pkgs/development/python-modules/cyipopt/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cyipopt" ];
 
   meta = {
-    description = "Cython interface for the interior point optimzer IPOPT";
+    description = "Cython interface for the interior point optimizer IPOPT";
     homepage = "https://github.com/mechmotum/cyipopt";
     changelog = "https://github.com/mechmotum/cyipopt/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.epl20;
diff --git a/pkgs/development/python-modules/django-ckeditor/default.nix b/pkgs/development/python-modules/django-ckeditor/default.nix
index d33dae8bcff6..3142f6f7518e 100644
--- a/pkgs/development/python-modules/django-ckeditor/default.nix
+++ b/pkgs/development/python-modules/django-ckeditor/default.nix
@@ -64,13 +64,13 @@ buildPythonPackage rec {
         CKEditor 4 package is provided by its upstream developers as a
         non-free/commercial LTS package until December 2028.
 
-        Note that while there are publically known vulnerabilities for the
+        Note that while there are publicly known vulnerabilities for the
         CKEditor 4 series, the exploitability of these issues depends on how
         CKEditor is used by the given Django application.
 
         Further information:
 
-        * List of vulnerabilites fixed in CKEditor 4.24.0-lts:
+        * List of vulnerabilities fixed in CKEditor 4.24.0-lts:
 
           * GHSA-fq6h-4g8v-qqvm
           * GHSA-fq6h-4g8v-qqvm
diff --git a/pkgs/development/python-modules/django-weasyprint/default.nix b/pkgs/development/python-modules/django-weasyprint/default.nix
index 682ececb7df3..1f2cbbc79b3c 100644
--- a/pkgs/development/python-modules/django-weasyprint/default.nix
+++ b/pkgs/development/python-modules/django-weasyprint/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "django_weasyprint" ];
 
   meta = {
-    description = "Django class-based view generating PDF resposes using WeasyPrint";
+    description = "Django class-based view generating PDF responses using WeasyPrint";
     homepage = "https://github.com/fdemmer/django-weasyprint";
     changelog = "https://github.com/fdemmer/django-weasyprint/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/djmail/default.nix b/pkgs/development/python-modules/djmail/default.nix
index 27884eac344d..3e7128aeffe6 100644
--- a/pkgs/development/python-modules/djmail/default.nix
+++ b/pkgs/development/python-modules/djmail/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   format = "setuptools";
 
   meta = {
-    description = "Simple, powerfull and nonobstructive django email middleware";
+    description = "Simple, powerful and nonobstructive django email middleware";
     homepage = "https://github.com/bameda/djmail";
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
index 8990619423a4..5ee8d1ae22c3 100644
--- a/pkgs/development/python-modules/emmiai-noether/default.nix
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -101,7 +101,7 @@ buildPythonPackage (finalAttrs: {
     "test_total_cpu_count_mac"
     "test_total_cpu_count_windows"
 
-    # Numerical precision asertion errors since torch was updated to 2.12.0
+    # Numerical precision assertion errors since torch was updated to 2.12.0
     # AssertionError: Output is not as expected
     "test_ab_upt_determinism_regression_check"
     "test_double_kwargs"
diff --git a/pkgs/development/python-modules/events/default.nix b/pkgs/development/python-modules/events/default.nix
index 95aee81f45de..140da15972c4 100644
--- a/pkgs/development/python-modules/events/default.nix
+++ b/pkgs/development/python-modules/events/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   enabledTestPaths = [ "events/tests/tests.py" ];
 
   meta = {
-    description = "Bringing the elegance of C# EventHanlder to Python";
+    description = "Bringing the elegance of C# EventHandler to Python";
     homepage = "https://events.readthedocs.org";
     changelog = "https://github.com/pyeve/events/blob/v0.5/CHANGES";
     license = lib.licenses.bsd3;
diff --git a/pkgs/development/python-modules/flask-session-captcha/default.nix b/pkgs/development/python-modules/flask-session-captcha/default.nix
index 4daa239ae310..907705e02c24 100644
--- a/pkgs/development/python-modules/flask-session-captcha/default.nix
+++ b/pkgs/development/python-modules/flask-session-captcha/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "flask_session_captcha" ];
 
   meta = {
-    description = "Captcha implemention for flask";
+    description = "Captcha implementation for flask";
     homepage = "https://github.com/Tethik/flask-session-captcha";
     changelog = "https://github.com/Tethik/flask-session-captcha/releases/tag/v${version}";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/gfal2-util/default.nix b/pkgs/development/python-modules/gfal2-util/default.nix
index 408a265a5e0a..83e976e62dda 100644
--- a/pkgs/development/python-modules/gfal2-util/default.nix
+++ b/pkgs/development/python-modules/gfal2-util/default.nix
@@ -53,7 +53,7 @@
         # With these functionality tests, it should be safe to merge version bumps once all the tests are passed.
         tests =
           let
-            # Use the the bin output hash of gfal2-util as version to ensure that
+            # Use the bin output hash of gfal2-util as version to ensure that
             # the test gets rebuild everytime gfal2-util gets rebuild
             versionFODTests =
               finalAttrs.version + "-" + lib.substring (lib.stringLength builtins.storeDir + 1) 32 "${self}";
diff --git a/pkgs/development/python-modules/gotailwind/default.nix b/pkgs/development/python-modules/gotailwind/default.nix
index be7729054ede..f1bbf76b58a5 100644
--- a/pkgs/development/python-modules/gotailwind/default.nix
+++ b/pkgs/development/python-modules/gotailwind/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "gotailwind" ];
 
   meta = {
-    description = "Modul to communicate with Tailwind garage door openers";
+    description = "Module to communicate with Tailwind garage door openers";
     homepage = "https://github.com/frenck/python-gotailwind";
     changelog = "https://github.com/frenck/python-gotailwind/releases/tag/${src.tag}";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/hebg/default.nix b/pkgs/development/python-modules/hebg/default.nix
index 01cca8dd7dec..1d76d0c21193 100644
--- a/pkgs/development/python-modules/hebg/default.nix
+++ b/pkgs/development/python-modules/hebg/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "hebg" ];
 
   meta = {
-    description = "Hierachical Explainable Behaviors using Graphs";
+    description = "Hierarchical Explainable Behaviors using Graphs";
     homepage = "https://github.com/IRLL/HEB_graphs";
     changelog = "https://github.com/IRLL/HEB_graphs/releases/tag/${version}";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
index 4763e41f3cb2..219ccd5951d4 100644
--- a/pkgs/development/python-modules/highctidh/default.nix
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    description = "Fork of high-ctidh as as a portable shared library with Python bindings";
+    description = "Fork of high-ctidh as a portable shared library with Python bindings";
     homepage = "https://codeberg.org/vula/highctidh";
     license = lib.licenses.publicDomain;
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
index 820fbce0b133..f8df56888a7b 100644
--- a/pkgs/development/python-modules/imantics/default.nix
+++ b/pkgs/development/python-modules/imantics/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage {
   pythonImportsCheck = [ "imantics" ];
 
   meta = {
-    description = "Convert and visualize many annotation formats for object dectection and localization";
+    description = "Convert and visualize many annotation formats for object detection and localization";
     homepage = "https://github.com/jsbroks/imantics";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.rakesh4g ];
diff --git a/pkgs/development/python-modules/jieba/default.nix b/pkgs/development/python-modules/jieba/default.nix
index edaf27047e84..0568ec71ead6 100644
--- a/pkgs/development/python-modules/jieba/default.nix
+++ b/pkgs/development/python-modules/jieba/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   '';
 
   meta = {
-    description = "Chinese Words Segementation Utilities";
+    description = "Chinese Words Segmentation Utilities";
     homepage = "https://github.com/fxsjy/jieba";
     license = lib.licenses.mit;
     teams = [ lib.teams.tts ];
diff --git a/pkgs/development/python-modules/kanalizer/default.nix b/pkgs/development/python-modules/kanalizer/default.nix
index 5c2a696f3b1c..f365b7a520cc 100644
--- a/pkgs/development/python-modules/kanalizer/default.nix
+++ b/pkgs/development/python-modules/kanalizer/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "kanalizer" ];
 
   meta = {
-    description = "Library that guesses the Japanese pronounciation of English words";
+    description = "Library that guesses the Japanese pronunciation of English words";
     homepage = "https://github.com/VOICEVOX/kanalizer";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tomasajt ];
diff --git a/pkgs/development/python-modules/laspy/default.nix b/pkgs/development/python-modules/laspy/default.nix
index b7f9fce11cef..e21808d3139e 100644
--- a/pkgs/development/python-modules/laspy/default.nix
+++ b/pkgs/development/python-modules/laspy/default.nix
@@ -6,7 +6,7 @@
   # build-system
   hatchling,
 
-  # depenencies
+  # dependencies
   laszip,
   lazrs,
   numpy,
diff --git a/pkgs/development/python-modules/libpass/default.nix b/pkgs/development/python-modules/libpass/default.nix
index 8839bed97133..412de0e08820 100644
--- a/pkgs/development/python-modules/libpass/default.nix
+++ b/pkgs/development/python-modules/libpass/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # timming sensitive
+    # timing sensitive
     "test_dummy_verify"
     "test_encrypt_cost_timing"
   ];
diff --git a/pkgs/development/python-modules/licomp-oslc-handbook/default.nix b/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
index b1bb09dc8238..837ccee0c3be 100644
--- a/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
+++ b/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Licomp implementaiton of OSLC-handbook";
+    description = "Licomp implementation of OSLC-handbook";
     homepage = "https://github.com/hesa/licomp-oslc-handbook";
     changelog = "https://github.com/hesa/licomp-oslc-handbook/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
index 3c82fbc43603..6040200dffc2 100644
--- a/pkgs/development/python-modules/lupa/default.nix
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scoder";
     repo = "lupa";
     tag = "lupa-${finalAttrs.version}";
-    # we fetch the vendored lua sources for gracefull de-vendor degredation when a new lua is added
+    # we fetch the vendored lua sources for graceful de-vendor degradation when a new lua is added
     fetchSubmodules = true;
     hash = "sha256-XLBUQ1TrzWWST9RJdMTnpsceldDNzidnL82bixLhSRA=";
   };
diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 7ca6a5b9fe3a..915d0f03fdf8 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -122,7 +122,7 @@ buildPythonPackage rec {
     "test_connect_wrapper"
     # time dependent and flaky
     "test_transfer_monitor_callbacks"
-    # _plain_data_generator yields str but test expectes bytes
+    # _plain_data_generator yields str but test expects bytes
     "test_upload_retry"
     "test_upload_text_file_object"
   ]
diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 4ed430f34689..15bb426b61ff 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  # meson-python respectes MACOSX_DEPLOYMENT_TARGET, but compares it with the
+  # meson-python respects MACOSX_DEPLOYMENT_TARGET, but compares it with the
   # actual platform version during tests, which mismatches.
   # https://github.com/mesonbuild/meson-python/issues/760
   # FIXME: drop in 0.19.0
diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
index 46d7a5277436..d1e0e0d45234 100644
--- a/pkgs/development/python-modules/mpi4py/default.nix
+++ b/pkgs/development/python-modules/mpi4py/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  # skip spawn related tests for openmpi implemention
+  # skip spawn related tests for openmpi implementation
   # see https://github.com/mpi4py/mpi4py/issues/545#issuecomment-2343011460
   env.MPI4PY_TEST_SPAWN = if mpi.pname == "openmpi" then 0 else 1;
 
diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index ef6646c856b5..68587c7c345f 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -129,7 +129,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # circular dependency on distutils
     "mypyc/test/test_external.py"
-    # fails to find tyoing_extensions
+    # fails to find typing_extensions
     "mypy/test/testcmdline.py"
     "mypy/test/testdaemon.py"
     # fails to find setuptools
diff --git a/pkgs/development/python-modules/ofxclient/default.nix b/pkgs/development/python-modules/ofxclient/default.nix
index 36d1899ab2a3..5d1952dd967f 100644
--- a/pkgs/development/python-modules/ofxclient/default.nix
+++ b/pkgs/development/python-modules/ofxclient/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/captin411/ofxclient";
-    description = "OFX client for dowloading transactions from banks";
+    description = "OFX client for downloading transactions from banks";
     mainProgram = "ofxclient";
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 250bea6c2290..3e33769956f1 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -89,7 +89,7 @@ buildPythonPackage {
   # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
   # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
   #
-  # While this problem has existed for a while, it started occuring at import time since the update
+  # While this problem has existed for a while, it started occurring at import time since the update
   # of onnxruntime to 1.23.1 (https://github.com/NixOS/nixpkgs/pull/450587)
   pythonImportsCheck =
     lib.optionals (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64))
diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index f8b7fbfa7851..db55099dd100 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -133,7 +133,7 @@ buildPythonPackage (finalAttrs: {
     "test_mistral_type_adapter_input_list"
     "test_mistral_type_adapter_input_text"
 
-    # Try to dowload models from Hugging Face Hub
+    # Try to download models from Hugging Face Hub
     "test_application_callable_call"
     "test_application_generator_reuse"
     "test_application_template_call"
@@ -229,7 +229,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = [
-    # Try to dowload models from Hugging Face Hub
+    # Try to download models from Hugging Face Hub
     "tests/backends/test_backends.py"
     "tests/backends/test_llguidance.py"
     "tests/backends/test_outlines_core.py"
diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
index 5768eba865f4..c1d451b99b0a 100644
--- a/pkgs/development/python-modules/paddleocr/default.nix
+++ b/pkgs/development/python-modules/paddleocr/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
     # unmaintained and has been removed from nixpkgs.
     #
     # The image OCR feature of PaddleOCR doesn't use these classes though, so
-    # they work even after stripping the the `IaaAugment` and `CopyPaste`
+    # they work even after stripping the `IaaAugment` and `CopyPaste`
     # exports. It probably breaks some of the OCR model creation tooling that
     # PaddleOCR provides, however.
     ./remove-import-imaug.patch
diff --git a/pkgs/development/python-modules/paramax/default.nix b/pkgs/development/python-modules/paramax/default.nix
index 26394247a3ee..28fab00b0be8 100644
--- a/pkgs/development/python-modules/paramax/default.nix
+++ b/pkgs/development/python-modules/paramax/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Small library of paramaterizations and parameter constraints for PyTrees";
+    description = "Small library of parameterizations and parameter constraints for PyTrees";
     homepage = "https://github.com/danielward27/paramax";
     changelog = "https://github.com/danielward27/paramax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
index e2c228224f9c..3a7878252aa3 100644
--- a/pkgs/development/python-modules/pijuice/default.nix
+++ b/pkgs/development/python-modules/pijuice/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   patches = [
     # The pijuice_cli.cli file doesn't have a shebang as the first line of the
     # script. Without it, the pythonWrapPrograms hook will not wrap the program.
-    # Add a python shebang here so that the the hook is triggered.
+    # Add a python shebang here so that the hook is triggered.
     ./patch-shebang.diff
   ];
 
diff --git a/pkgs/development/python-modules/piper-phonemize/default.nix b/pkgs/development/python-modules/piper-phonemize/default.nix
index 2c9e443d1400..6ba5a0ebf495 100644
--- a/pkgs/development/python-modules/piper-phonemize/default.nix
+++ b/pkgs/development/python-modules/piper-phonemize/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage {
   meta = {
     # dylib import fails with no LC_RPATH's found
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86;
-    description = "Phonemization libary used by Piper text to speech system";
+    description = "Phonemization library used by Piper text to speech system";
     inherit (piper-phonemize-native.meta) homepage license maintainers;
   };
 }
diff --git a/pkgs/development/python-modules/pkginfo/default.nix b/pkgs/development/python-modules/pkginfo/default.nix
index da9483a54b5d..5106a6865554 100644
--- a/pkgs/development/python-modules/pkginfo/default.nix
+++ b/pkgs/development/python-modules/pkginfo/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     homepage = "https://code.launchpad.net/~tseaver/pkginfo";
     longDescription = ''
       This package provides an API for querying the distutils metadata
-      written in the PKG-INFO file inside a source distriubtion (an sdist)
+      written in the PKG-INFO file inside a source distribution (an sdist)
       or a binary distribution (e.g., created by running bdist_egg). It can
       also query the EGG-INFO directory of an installed distribution, and the
       *.egg-info stored in a “development checkout” (e.g, created by running
diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index aa72823e4158..757b3494e89e 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -110,7 +110,7 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # fails to launch kaleido subprocess
     "tests/test_optional/test_kaleido"
-    # requiress access to osascript, which is not available while building
+    # requires access to osascript, which is not available while building
     "tests/test_plot.py::test_plot[plotly-psnr-rgb]"
     # numpy2 related error, RecursionError
     # See: https://github.com/plotly/plotly.py/issues/4852
diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
index 7f983879fb6c..ec97d4a3e939 100644
--- a/pkgs/development/python-modules/port-for/default.nix
+++ b/pkgs/development/python-modules/port-for/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/kmike/port-for";
-    description = "Command-line utility and library that helps with TCP port managment";
+    description = "Command-line utility and library that helps with TCP port management";
     mainProgram = "port-for";
     changelog = "https://github.com/kmike/port-for/blob/v${version}/CHANGES.rst";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/proxy-tools/default.nix b/pkgs/development/python-modules/proxy-tools/default.nix
index 35186b275835..6579d40a04ac 100644
--- a/pkgs/development/python-modules/proxy-tools/default.nix
+++ b/pkgs/development/python-modules/proxy-tools/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/jtushman/proxy_tools";
-    description = "Simple (hopefuly useful) Proxy (as in the GoF design pattern) implementation for Python";
+    description = "Simple (hopefully useful) Proxy (as in the GoF design pattern) implementation for Python";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ jojosch ];
   };
diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index d1ab8e98969c..cb9886a4d418 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   # https://github.com/giampaolo/psutil/issues/1715
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  # In addition to the issues listed above there are some that occure due to
+  # In addition to the issues listed above there are some that occur due to
   # our sandboxing which we can work around by disabling some tests:
   # - cpu_times was flaky on darwin
   # - the other disabled tests are likely due to sandboxing (missing specific errors)
diff --git a/pkgs/development/python-modules/pyclip/default.nix b/pkgs/development/python-modules/pyclip/default.nix
index 1978d20f7a6b..4c0686e345f6 100644
--- a/pkgs/development/python-modules/pyclip/default.nix
+++ b/pkgs/development/python-modules/pyclip/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   '';
 
   # Tests require `pbcopy` and `pbpaste` on darwin, which are dependencies that are not
-  # available in the build environemt.
+  # available in the build environment.
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
diff --git a/pkgs/development/python-modules/pyezvizapi/default.nix b/pkgs/development/python-modules/pyezvizapi/default.nix
index 0ad8bf21c2fd..e45d19712b6f 100644
--- a/pkgs/development/python-modules/pyezvizapi/default.nix
+++ b/pkgs/development/python-modules/pyezvizapi/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    description = "Python interface for for Ezviz cameras";
+    description = "Python interface for Ezviz cameras";
     homepage = "https://github.com/RenierM26/pyEzvizApi";
     changelog = "https://github.com/RenierM26/pyEzvizApi/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/pynmea2/default.nix b/pkgs/development/python-modules/pynmea2/default.nix
index 7be55294d796..8328aeca129c 100644
--- a/pkgs/development/python-modules/pynmea2/default.nix
+++ b/pkgs/development/python-modules/pynmea2/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pynmea2" ];
 
   meta = {
-    description = "Python library for the NMEA 0183 protcol";
+    description = "Python library for the NMEA 0183 protocol";
     homepage = "https://github.com/Knio/pynmea2";
     license = lib.licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/pypoolstation/default.nix b/pkgs/development/python-modules/pypoolstation/default.nix
index d089baeaabbc..439323e91d13 100644
--- a/pkgs/development/python-modules/pypoolstation/default.nix
+++ b/pkgs/development/python-modules/pypoolstation/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "pypoolstation" ];
 
   meta = {
-    description = "Python library to interact the the Poolstation platform";
+    description = "Python library to interact with the Poolstation platform";
     homepage = "https://github.com/cibernox/PyPoolstation";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
index b37b97e135fa..3a3c3377ad72 100644
--- a/pkgs/development/python-modules/pypubsub/default.nix
+++ b/pkgs/development/python-modules/pypubsub/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage {
 
   meta = {
     homepage = "https://github.com/schollii/pypubsub";
-    description = "Python 3 publish-subcribe library";
+    description = "Python 3 publish-subscribe library";
     longDescription = ''
       Provides a publish-subscribe API to facilitate event-based or
       message-based  architecture in a single-process application. It is pure
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 89f5cc650dca..8a572b910fc2 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -94,7 +94,7 @@ buildPythonPackage rec {
     '';
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 84ee543ffa41..da2f0a18ccef 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -66,7 +66,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqt3d/default.nix b/pkgs/development/python-modules/pyqt3d/default.nix
index 364958d78309..acc1e74c4af0 100644
--- a/pkgs/development/python-modules/pyqt3d/default.nix
+++ b/pkgs/development/python-modules/pyqt3d/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   ];
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqt6-charts/default.nix b/pkgs/development/python-modules/pyqt6-charts/default.nix
index a5234ebce56c..871a797627ee 100644
--- a/pkgs/development/python-modules/pyqt6-charts/default.nix
+++ b/pkgs/development/python-modules/pyqt6-charts/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   '';
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqt6-webengine/default.nix b/pkgs/development/python-modules/pyqt6-webengine/default.nix
index 009390998e4c..dce54735a53e 100644
--- a/pkgs/development/python-modules/pyqt6-webengine/default.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   '';
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqtchart/default.nix b/pkgs/development/python-modules/pyqtchart/default.nix
index 8046f242a60a..f8285036647c 100644
--- a/pkgs/development/python-modules/pyqtchart/default.nix
+++ b/pkgs/development/python-modules/pyqtchart/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   ];
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pyqtdatavisualization/default.nix b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
index 1194b2177c2e..3756cec91b9e 100644
--- a/pkgs/development/python-modules/pyqtdatavisualization/default.nix
+++ b/pkgs/development/python-modules/pyqtdatavisualization/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   ];
 
   enableParallelBuilding = true;
-  # HACK: paralellize compilation of make calls within pyqt's setup.py
+  # HACK: parallelize compilation of make calls within pyqt's setup.py
   # pkgs/stdenv/generic/setup.sh doesn't set this for us because
   # make gets called by python code and not its build phase
   # format=pyproject means the pip-build-hook hook gets used to build this project
diff --git a/pkgs/development/python-modules/pytest-docker-tools/default.nix b/pkgs/development/python-modules/pytest-docker-tools/default.nix
index 69d78aabf139..df851f3f817d 100644
--- a/pkgs/development/python-modules/pytest-docker-tools/default.nix
+++ b/pkgs/development/python-modules/pytest-docker-tools/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pytest_docker_tools" ];
 
   meta = {
-    description = "Opionated helpers for creating py.test fixtures for Docker integration and smoke testing environments";
+    description = "Opinionated helpers for creating py.test fixtures for Docker integration and smoke testing environments";
     homepage = "https://github.com/Jc2k/pytest-docker-tools";
     changelog = "https://github.com/Jc2k/pytest-docker-tools/releases/tag/${version}";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
index dc6ad358c88a..4c93ceef35b7 100644
--- a/pkgs/development/python-modules/python-arango/default.nix
+++ b/pkgs/development/python-modules/python-arango/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # ArangoDB has been removed from Nixpkgs due to lack of maintenace,
+  # ArangoDB has been removed from Nixpkgs due to lack of maintenance,
   # so we cannot run the tests at present.
   #
   # Before that, the issue was:
diff --git a/pkgs/development/python-modules/python-decouple/default.nix b/pkgs/development/python-modules/python-decouple/default.nix
index 3c2d3a4ca14c..1811cfffd040 100644
--- a/pkgs/development/python-modules/python-decouple/default.nix
+++ b/pkgs/development/python-modules/python-decouple/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "decouple" ];
 
   meta = {
-    description = "Module to handle code and condifuration";
+    description = "Module to handle code and configuration";
     homepage = "https://github.com/HBNetwork/python-decouple";
     changelog = "https://github.com/HBNetwork/python-decouple/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/python-pooldose/default.nix b/pkgs/development/python-modules/python-pooldose/default.nix
index 98514cb947d5..04c2ac7ecbea 100644
--- a/pkgs/development/python-modules/python-pooldose/default.nix
+++ b/pkgs/development/python-modules/python-pooldose/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/lmaertin/python-pooldose/blob/${src.tag}/CHANGELOG.md";
-    description = "Unoffical async Python client for SEKO PoolDose devices";
+    description = "Unofficial async Python client for SEKO PoolDose devices";
     homepage = "https://github.com/lmaertin/python-pooldose";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
diff --git a/pkgs/development/python-modules/python-vipaccess/default.nix b/pkgs/development/python-modules/python-vipaccess/default.nix
index b4c7e0d7bec1..0aa884029da0 100644
--- a/pkgs/development/python-modules/python-vipaccess/default.nix
+++ b/pkgs/development/python-modules/python-vipaccess/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     requests
   ];
 
-  # unittest based tests using yield, imcompatible with pytest
+  # unittest based tests using yield, incompatible with pytest
   # test_check_token_detects_valid_hotp_token,
   # test_check_token_detects_valid_totp_token and
   postPatch = ''
diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index 1943f8c83c40..2b0428ecd985 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -60,7 +60,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/tr4nt0r/python-xbox/releases/tag/${src.tag}";
-    description = ":ibrary to authenticate with Xbox Network and use their API";
+    description = "Library to authenticate with Xbox Network and use their API";
     homepage = "https://github.com/tr4nt0r/python-xbox";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index b1813ac5717d..822be5223dce 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
       ctypes behind a set of classes that encapsulate GnuTLS sessions, certificates
       and credentials and expose them to python applications using a simple API.
 
-      The package also includes a Twisted interface that has seamless intergration
+      The package also includes a Twisted interface that has seamless integration
       with Twisted, providing connectTLS and listenTLS methods on the Twisted
       reactor once imported (the methods are automatically attached to the reactor
       by simply importing the GnuTLS Twisted interface module).
diff --git a/pkgs/development/python-modules/regional/default.nix b/pkgs/development/python-modules/regional/default.nix
index 62bcc2d639d6..858d19a8ab4c 100644
--- a/pkgs/development/python-modules/regional/default.nix
+++ b/pkgs/development/python-modules/regional/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage {
   ];
 
   meta = {
-    description = "Simple manipualtion and display of spatial regions";
+    description = "Simple manipulation and display of spatial regions";
     homepage = "https://github.com/freeman-lab/regional";
     license = lib.licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index 07eef09a597b..c0f0ede2371b 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   '';
 
   env = {
-    # This relaxes the timeing assertions thus making the tests less flaky
+    # This relaxes the timing assertions thus making the tests less flaky
     CI = "1";
   };
 
diff --git a/pkgs/development/python-modules/rnginline/default.nix b/pkgs/development/python-modules/rnginline/default.nix
index 670e068e22b6..2574f9d63f46 100644
--- a/pkgs/development/python-modules/rnginline/default.nix
+++ b/pkgs/development/python-modules/rnginline/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "rnginline" ];
 
   meta = {
-    description = "Python library and command-line tool for loading multi-file RELAX NG schemas from arbitary URLs, and flattening them into a single RELAX NG schema";
+    description = "Python library and command-line tool for loading multi-file RELAX NG schemas from arbitrary URLs, and flattening them into a single RELAX NG schema";
     homepage = "https://github.com/h4l/rnginline";
     changelog = "https://github.com/h4l/rnginline/blob/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
diff --git a/pkgs/development/python-modules/rokuecp/default.nix b/pkgs/development/python-modules/rokuecp/default.nix
index d5da192175a4..811e834918ab 100644
--- a/pkgs/development/python-modules/rokuecp/default.nix
+++ b/pkgs/development/python-modules/rokuecp/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Network related tests are having troube in the sandbox
+    # Network related tests are having trouble in the sandbox
     "test_resolve_hostname"
     "test_get_dns_state"
     # Assertion issue
diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index e1865c64c8a8..d3e0beedcd65 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -133,7 +133,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Pre-genrating license index
+  # Pre-generating license index
   postInstall = ''
     $out/bin/scancode-reindex-licenses
   '';
diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index 5295783c9764..1eb4298fca2e 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -184,7 +184,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pytestFlags = [
-    # UserWarning: 'where' used without 'out', expect unitialized memory in output.
+    # UserWarning: 'where' used without 'out', expect uninitialized memory in output.
     # If this is intentional, use out=None.
     "-Wignore::UserWarning"
   ];
diff --git a/pkgs/development/python-modules/seedir/default.nix b/pkgs/development/python-modules/seedir/default.nix
index 902a8beceec8..a8c2f0421125 100644
--- a/pkgs/development/python-modules/seedir/default.nix
+++ b/pkgs/development/python-modules/seedir/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "seedir" ];
 
   meta = {
-    description = "Module for for creating, editing, and reading folder tree diagrams";
+    description = "Module for creating, editing, and reading folder tree diagrams";
     homepage = "https://github.com/earnestt1234/seedir";
     changelog = "https://github.com/earnestt1234/seedir/releases/tag/v${version}";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix
index 8b36587e5dfb..d39d01e59b72 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-http/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Snakemake storage plugin for donwloading input files from HTTP(s)";
+    description = "Snakemake storage plugin for downloading input files from HTTP(s)";
     homepage = "https://github.com/snakemake/snakemake-storage-plugin-http";
     changelog = "https://github.com/snakemake/snakemake-storage-plugin-http/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index e8fdb1b7cf9a..1917b44e7f8d 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -10,7 +10,7 @@
 
   writableTmpDirAsHomeHook,
 
-  # dependenices
+  # dependencies
   nipreps-versions,
   platformdirs,
   pybids,
diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
index 4d4e0a257e20..3211a2de161d 100644
--- a/pkgs/development/python-modules/tiledb/default.nix
+++ b/pkgs/development/python-modules/tiledb/default.nix
@@ -65,7 +65,7 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  # We have to run pytest from a diffferent directory to force it to import tiledb from $out
+  # We have to run pytest from a different directory to force it to import tiledb from $out
   # otherwise it cannot be imported because extension modules are not compiled in sources
   checkPhase = ''
     pushd "$TMPDIR"
diff --git a/pkgs/development/python-modules/torch-cluster/default.nix b/pkgs/development/python-modules/torch-cluster/default.nix
index 83c47b0d9867..0260e6e138ce 100644
--- a/pkgs/development/python-modules/torch-cluster/default.nix
+++ b/pkgs/development/python-modules/torch-cluster/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   ];
 
   # Otherwise python imports torch_cluster from /build/source instead of $out/..., which fails when
-  # trying to load the inexistant .so artifacts.
+  # trying to load the nonexistent .so artifacts.
   preCheck = ''
     rm -rf torch_cluster
   '';
diff --git a/pkgs/development/python-modules/torchlibrosa/default.nix b/pkgs/development/python-modules/torchlibrosa/default.nix
index 3c20af7eeeec..3c5601a89aa9 100644
--- a/pkgs/development/python-modules/torchlibrosa/default.nix
+++ b/pkgs/development/python-modules/torchlibrosa/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "torchlibrosa" ];
 
   meta = {
-    description = "PyTorch implemention of part of librosa functions";
+    description = "PyTorch implementation of part of librosa functions";
     homepage = "https://github.com/qiuqiangkong/torchlibrosa";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ azuwis ];
diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 43db2040c220..a52bc0323e3c 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -264,7 +264,7 @@ buildPythonPackage (finalAttrs: {
     "test_trans_serial_env_check"
     "test_transform_env"
 
-    # undeterministic
+    # nondeterministic
     "test_distributed_collector_updatepolicy"
     "test_timeit"
 
diff --git a/pkgs/development/python-modules/torchsnapshot/default.nix b/pkgs/development/python-modules/torchsnapshot/default.nix
index abef8ccc4f34..97bf01d541a7 100644
--- a/pkgs/development/python-modules/torchsnapshot/default.nix
+++ b/pkgs/development/python-modules/torchsnapshot/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   # _pickle.UnpicklingError: Weights only load failed.
-  # torchsnapshot needs to adapt to the change of torch.load that occured in 2.6.0:
+  # torchsnapshot needs to adapt to the change of torch.load that occurred in 2.6.0:
   # https://pytorch.org/docs/stable/generated/torch.load.html
   postPatch = ''
     substituteInPlace torchsnapshot/io_preparers/object.py \
diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index db8647113d7e..c00b3c8bcef2 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -114,7 +114,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
         --replace-fail "pybind11[global]" "pybind11" \
         --replace-fail '"pip", "torch>=2.1", "jax>=0.5.0", "flax>=0.7.1"' ""
     ''
-    # Harcode the path to the output store path that transformer_engine will use to import
+    # Hardcode the path to the output store path that transformer_engine will use to import
     # - libtransformer_engine.so
     # - transformer_engine_jax.cpython-313-x86_64-linux-gnu.so
     # - transformer_engine_torch.cpython-313-x86_64-linux-gnu.so
diff --git a/pkgs/development/python-modules/usb-devices/default.nix b/pkgs/development/python-modules/usb-devices/default.nix
index 3034eb46cea3..a642b33f8cc3 100644
--- a/pkgs/development/python-modules/usb-devices/default.nix
+++ b/pkgs/development/python-modules/usb-devices/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "usb_devices" ];
 
   meta = {
-    description = "Library for for mapping, describing, and resetting USB devices";
+    description = "Library for mapping, describing, and resetting USB devices";
     homepage = "https://github.com/Bluetooth-Devices/usb-devices";
     changelog = "https://github.com/Bluetooth-Devices/usb-devices/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index d79361ccbb7c..cc5467662ba6 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -422,7 +422,7 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert 'did you mean https://api.wandb.ai' in '1'
     "test_login_bad_host"
 
-    # Asserttion error: 1 != 0 (testing system exit code)
+    # Assertion error: 1 != 0 (testing system exit code)
     "test_login_host_trailing_slash_fix_invalid"
 
     # Breaks in sandbox: "Timed out waiting for wandb service to start"
diff --git a/pkgs/development/python-modules/wcmatch/default.nix b/pkgs/development/python-modules/wcmatch/default.nix
index 9b6567366931..3627c89c63a8 100644
--- a/pkgs/development/python-modules/wcmatch/default.nix
+++ b/pkgs/development/python-modules/wcmatch/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "wcmatch" ];
 
   meta = {
-    description = "Wilcard File Name matching library";
+    description = "Wildcard File Name matching library";
     homepage = "https://github.com/facelessuser/wcmatch";
     license = lib.licenses.mit;
     maintainers = [ ];
diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 749ab60242f5..68a092bf6fc6 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -317,8 +317,8 @@ let
               "--url=https://github.com/gradle/gradle"
               "--use-github-releases"
               # Gradle’s .0 releases are tagged as `vX.Y.0`, but the actual
-              # release version omits the `.0`, so we’ll wanto to only capture
-              # the version up but not including the the trailing `.0`.
+              # release version omits the `.0`, so we’ll want to only capture
+              # the version up to but not including the trailing `.0`.
               "--version-regex=^v(${updateScriptMajorVersion}\\.\\d+(?:\\.[1-9]\\d?)?)(\\.0)?$"
             ];
           }
diff --git a/pkgs/development/tools/electron/binary/update.py b/pkgs/development/tools/electron/binary/update.py
index 1ee10323df6e..6ed59e8c7dd6 100755
--- a/pkgs/development/tools/electron/binary/update.py
+++ b/pkgs/development/tools/electron/binary/update.py
@@ -35,7 +35,7 @@ from update_util import *
 # Relatice path to the electron-bin info.json
 BINARY_INFO_JSON = "info.json"
 
-# Relative path the the electron-chromedriver info.json
+# Relative path to the electron-chromedriver info.json
 CHROMEDRIVER_INFO_JSON = "../chromedriver/info.json"
 
 logger = logging.getLogger(__name__)
diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index 83f2ea787d04..ad6124847afb 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -259,7 +259,7 @@ def update(version: str, commit: bool, force: bool) -> None:
 @click.option("-c", "--commit", is_flag=True, default=False, help="Commit the result")
 @click.option("-f", "--force", is_flag=True, default=False, help="Skip up-to-date version check")
 def update_all(commit: bool, force: bool) -> None:
-    """Update all eletron-source releases at once
+    """Update all electron-source releases at once
 
     Args:
         commit: Whether to commit the result
diff --git a/pkgs/development/tools/prospector/setoptconf.nix b/pkgs/development/tools/prospector/setoptconf.nix
index 7e456c9bd5fa..065e1d2f9c1e 100644
--- a/pkgs/development/tools/prospector/setoptconf.nix
+++ b/pkgs/development/tools/prospector/setoptconf.nix
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     homepage = "https://pypi.org/project/setoptconf-tmp";
-    description = "Module for retrieving program settings from various sources in a consistant method";
+    description = "Module for retrieving program settings from various sources in a consistent method";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       kamadorueda
