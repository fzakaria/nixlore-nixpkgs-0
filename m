From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: remove unused definitions with nixf-diagnose
Date: Sun, 05 Oct 2025 21:47:05 +0000
Message-ID: <448958.patch.dec972295436@nixpkgs.nixlore.dev>
In-Reply-To: <448958@nixpkgs.nixlore.dev>
References: <448958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448958/commits/dec9722954369cec1c8a9edb412750bacce42c82
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/aks-mcp-server/package.nix            | 1 -
 pkgs/by-name/au/audiothekar/package.nix               | 2 --
 pkgs/by-name/au/autotrace/package.nix                 | 1 -
 pkgs/by-name/ca/caesura/package.nix                   | 1 -
 pkgs/by-name/ca/cambia/package.nix                    | 2 --
 pkgs/by-name/ca/capacities/package.nix                | 1 -
 pkgs/by-name/ca/carburetor/package.nix                | 1 -
 pkgs/by-name/ca/cargo-risczero/package.nix            | 1 -
 pkgs/by-name/ca/caribou/package.nix                   | 1 -
 pkgs/by-name/de/debase/package.nix                    | 1 -
 pkgs/by-name/de/decode-spam-headers/package.nix       | 1 -
 pkgs/by-name/de/deezer-enhanced/package.nix           | 4 ----
 pkgs/by-name/de/dep-scan/package.nix                  | 1 -
 pkgs/by-name/dt/dtee/package.nix                      | 1 -
 pkgs/by-name/f3/f3d/package.nix                       | 1 -
 pkgs/by-name/fe/feedbackd/package.nix                 | 1 -
 pkgs/by-name/fe/fermi2/package.nix                    | 1 -
 pkgs/by-name/fe/feroxbuster/package.nix               | 1 -
 pkgs/by-name/gk/gk-cli/package.nix                    | 1 -
 pkgs/by-name/gp/gp2c/package.nix                      | 1 -
 pkgs/by-name/gp/gpredict-unstable/package.nix         | 1 -
 pkgs/by-name/hp/hplip/package.nix                     | 7 -------
 pkgs/by-name/ku/kubernetes-validate/unwrapped.nix     | 1 -
 pkgs/by-name/lt/lttoolbox/package.nix                 | 1 -
 pkgs/by-name/no/node-core-utils/package.nix           | 1 -
 pkgs/by-name/no/nosql-booster/package.nix             | 1 -
 pkgs/by-name/os/osmo-hnbgw/package.nix                | 4 ----
 pkgs/by-name/os/osmo-hnodeb/package.nix               | 4 ----
 pkgs/by-name/os/osmo-iuh/package.nix                  | 4 ----
 pkgs/by-name/os/ostree-rs-ext/package.nix             | 1 -
 pkgs/by-name/pf/pff-tool/package.nix                  | 1 -
 pkgs/by-name/pf/pflotran/package.nix                  | 1 -
 pkgs/by-name/sa/sauce-connect/package.nix             | 1 -
 pkgs/by-name/so/solo5/package.nix                     | 2 ++
 pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix | 1 -
 pkgs/by-name/so/sonic-server/package.nix              | 1 -
 pkgs/by-name/uc/ucc/package.nix                       | 5 ++---
 pkgs/by-name/uh/uhd/package.nix                       | 2 --
 pkgs/by-name/ut/ut1999/package.nix                    | 1 -
 pkgs/by-name/xg/xgboost/package.nix                   | 5 ++---
 pkgs/by-name/xq/xquartz/package.nix                   | 1 -
 41 files changed, 6 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
index 27515f5e717b..c2bbe40b97c2 100644
--- a/pkgs/by-name/ak/aks-mcp-server/package.nix
+++ b/pkgs/by-name/ak/aks-mcp-server/package.nix
@@ -6,7 +6,6 @@
   makeBinaryWrapper,
   azure-cli,
   kubectl,
-  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
index a653cf0324ec..cb20e2941904 100644
--- a/pkgs/by-name/au/audiothekar/package.nix
+++ b/pkgs/by-name/au/audiothekar/package.nix
@@ -3,8 +3,6 @@
   fetchFromGitHub,
   buildDotnetModule,
   dotnetCorePackages,
-  audiothekar,
-  testers,
 }:
 
 buildDotnetModule rec {
diff --git a/pkgs/by-name/au/autotrace/package.nix b/pkgs/by-name/au/autotrace/package.nix
index 8e910f39d80e..056d9e870143 100644
--- a/pkgs/by-name/au/autotrace/package.nix
+++ b/pkgs/by-name/au/autotrace/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   gettext,
   intltool,
diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
index 812674c5767b..2eaf1d96512b 100644
--- a/pkgs/by-name/ca/caesura/package.nix
+++ b/pkgs/by-name/ca/caesura/package.nix
@@ -10,7 +10,6 @@
   lame,
   makeBinaryWrapper,
   sox,
-  writableTmpDirAsHomeHook,
 }:
 let
   runtimeDeps = [
diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index 6134050d9e90..b1f1d2c35e86 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  cargo-tauri,
   fetchpatch,
   nix-update-script,
   openssl,
diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index 7d2e6c68fd64..d6fe437de88d 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -8,7 +8,6 @@
 let
   pname = "capacities";
   version = "1.52.6";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://web.archive.org/web/20250519011655/https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/capacities-${version}.AppImage";
diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
index c7d96c44cede..6077df9a32e7 100644
--- a/pkgs/by-name/ca/carburetor/package.nix
+++ b/pkgs/by-name/ca/carburetor/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitLab,
-  fetchpatch2,
   python3Packages,
   appstream,
   desktop-file-utils,
diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
index 579345d9b265..8b5d06ed3369 100644
--- a/pkgs/by-name/ca/cargo-risczero/package.nix
+++ b/pkgs/by-name/ca/cargo-risczero/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchCrate,
   fetchurl,
   rustPlatform,
diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
index be87c6bf92fd..fac5a49c7d3b 100644
--- a/pkgs/by-name/ca/caribou/package.nix
+++ b/pkgs/by-name/ca/caribou/package.nix
@@ -24,7 +24,6 @@
 }:
 
 let
-  pname = "caribou";
   version = "0.4.21";
   pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
 in
diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
index c4e42b702aa5..9b155059b747 100644
--- a/pkgs/by-name/de/debase/package.nix
+++ b/pkgs/by-name/de/debase/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch, # Delete at next version bump.
   lib,
   libgit2,
   stdenv,
diff --git a/pkgs/by-name/de/decode-spam-headers/package.nix b/pkgs/by-name/de/decode-spam-headers/package.nix
index cb9bf70a67da..522e1d6711a0 100644
--- a/pkgs/by-name/de/decode-spam-headers/package.nix
+++ b/pkgs/by-name/de/decode-spam-headers/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   python3Packages,
 }:
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index d5d581facd37..a3ee064c6095 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -17,11 +17,7 @@
   at-spi2-atk,
   cups,
   gtk3,
-  pango,
-  cairo,
-  expat,
   systemdLibs,
-  alsa-lib,
   nwjs,
   libGL,
 }:
diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 9defda91b7f5..9ddaa87c4fb4 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   python3Packages,
   writableTmpDirAsHomeHook,
-  makeWrapper,
   cdxgen,
   nixosTests,
 }:
diff --git a/pkgs/by-name/dt/dtee/package.nix b/pkgs/by-name/dt/dtee/package.nix
index b8b92a3b1ade..5bbce56fbd0b 100644
--- a/pkgs/by-name/dt/dtee/package.nix
+++ b/pkgs/by-name/dt/dtee/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  pkgs,
   stdenv,
   # nativeBuildInputs
   gettext,
diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index f79b09b643c7..6c4657fdbc15 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   help2man,
   gzip,
diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index 0ddd195c745d..f53a94a2ae0a 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -20,7 +20,6 @@
   dbus,
   gmobile,
   umockdev,
-  feedbackd-device-themes,
   udevCheckHook,
   nix-update-script,
 }:
diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
index 9d391b476edc..446cce6e0e42 100644
--- a/pkgs/by-name/fe/fermi2/package.nix
+++ b/pkgs/by-name/fe/fermi2/package.nix
@@ -1,5 +1,4 @@
 {
-  config,
   lib,
   fetchFromGitHub,
   zlib,
diff --git a/pkgs/by-name/fe/feroxbuster/package.nix b/pkgs/by-name/fe/feroxbuster/package.nix
index edd176cb8460..457cea1d85d1 100644
--- a/pkgs/by-name/fe/feroxbuster/package.nix
+++ b/pkgs/by-name/fe/feroxbuster/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   openssl,
   pkg-config,
diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
index 52083ce92625..57f50c542b62 100644
--- a/pkgs/by-name/gk/gk-cli/package.nix
+++ b/pkgs/by-name/gk/gk-cli/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchzip,
-  coreutils,
   installShellFiles,
   makeWrapper,
   gitMinimal,
diff --git a/pkgs/by-name/gp/gp2c/package.nix b/pkgs/by-name/gp/gp2c/package.nix
index 4fe87cd93af4..98b1cec214f8 100644
--- a/pkgs/by-name/gp/gp2c/package.nix
+++ b/pkgs/by-name/gp/gp2c/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   stdenv,
   fetchurl,
   pari,
diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index ece1d7dbf747..9a907b9064f3 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   fetchFromGitHub,
   goocanvas3,
   nix-update-script,
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index fa9cd6bf492d..0c3a1a4b500f 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -63,13 +63,6 @@ let
     hplipPlatforms.${stdenv.hostPlatform.system}
       or (throw "HPLIP not supported on ${stdenv.hostPlatform.system}");
 
-  pluginArches = [
-    "x86_32"
-    "x86_64"
-    "arm32"
-    "arm64"
-  ];
-
 in
 
 python3Packages.buildPythonApplication {
diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
index 2c9098ab25fa..c2641ae0aab0 100644
--- a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
+++ b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
@@ -9,7 +9,6 @@
   pyyaml,
   referencing,
   typing-extensions,
-  pytestCheckHook,
   versionCheckHook,
 }:
 buildPythonPackage rec {
diff --git a/pkgs/by-name/lt/lttoolbox/package.nix b/pkgs/by-name/lt/lttoolbox/package.nix
index dd4e74203b78..b384b364f04a 100644
--- a/pkgs/by-name/lt/lttoolbox/package.nix
+++ b/pkgs/by-name/lt/lttoolbox/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   autoconf,
   automake,
diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index 21667d6417ae..2a9cecc7fdd8 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchurl,
   nix-update-script,
   versionCheckHook,
 }:
diff --git a/pkgs/by-name/no/nosql-booster/package.nix b/pkgs/by-name/no/nosql-booster/package.nix
index 7f0a145a5e9f..8d2ecb7eb795 100644
--- a/pkgs/by-name/no/nosql-booster/package.nix
+++ b/pkgs/by-name/no/nosql-booster/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  platforms,
   appimageTools,
   fetchurl,
 }:
diff --git a/pkgs/by-name/os/osmo-hnbgw/package.nix b/pkgs/by-name/os/osmo-hnbgw/package.nix
index 2713c05d0a06..9b8d0a451b92 100644
--- a/pkgs/by-name/os/osmo-hnbgw/package.nix
+++ b/pkgs/by-name/os/osmo-hnbgw/package.nix
@@ -13,10 +13,6 @@
   osmo-mgw,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-hnbgw";
   version = "1.4.0";
diff --git a/pkgs/by-name/os/osmo-hnodeb/package.nix b/pkgs/by-name/os/osmo-hnodeb/package.nix
index 7532621379c0..5b13d25e834c 100644
--- a/pkgs/by-name/os/osmo-hnodeb/package.nix
+++ b/pkgs/by-name/os/osmo-hnodeb/package.nix
@@ -13,10 +13,6 @@
   osmo-iuh,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-hnodeb";
   version = "0.1.1";
diff --git a/pkgs/by-name/os/osmo-iuh/package.nix b/pkgs/by-name/os/osmo-iuh/package.nix
index 367d294feb09..41242cd50797 100644
--- a/pkgs/by-name/os/osmo-iuh/package.nix
+++ b/pkgs/by-name/os/osmo-iuh/package.nix
@@ -12,10 +12,6 @@
   python3,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-iuh";
   version = "1.6.0";
diff --git a/pkgs/by-name/os/ostree-rs-ext/package.nix b/pkgs/by-name/os/ostree-rs-ext/package.nix
index 59f987917acc..61e54b044147 100644
--- a/pkgs/by-name/os/ostree-rs-ext/package.nix
+++ b/pkgs/by-name/os/ostree-rs-ext/package.nix
@@ -8,7 +8,6 @@
   openssl,
   zlib,
   ostree,
-  stdenv,
   util-linux,
   skopeo,
   gnutar,
diff --git a/pkgs/by-name/pf/pff-tool/package.nix b/pkgs/by-name/pf/pff-tool/package.nix
index 9b394c198bf3..4c6a7dfb4d01 100644
--- a/pkgs/by-name/pf/pff-tool/package.nix
+++ b/pkgs/by-name/pf/pff-tool/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
index 037df5e99e81..5fae2cfe5dd9 100644
--- a/pkgs/by-name/pf/pflotran/package.nix
+++ b/pkgs/by-name/pf/pflotran/package.nix
@@ -10,7 +10,6 @@
   lapack,
   parmetis,
   hdf5-fortran-mpi,
-  mpiCheckPhaseHook,
   python312Packages,
 }:
 
diff --git a/pkgs/by-name/sa/sauce-connect/package.nix b/pkgs/by-name/sa/sauce-connect/package.nix
index 27f558f8f3ae..6ffbbff7b4fb 100644
--- a/pkgs/by-name/sa/sauce-connect/package.nix
+++ b/pkgs/by-name/sa/sauce-connect/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  zlib,
   unzip,
   installShellFiles,
 }:
diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index 7f92d9d08b15..d9487991ba95 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation {
     runHook postCheck
   '';
 
+  passthru.targets = targets;
+
   meta = with lib; {
     description = "Sandboxed execution environment";
     homepage = "https://github.com/solo5/solo5";
diff --git a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
index 5b31c0da9048..93f3497b7a78 100644
--- a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   sonar-scanner-cli,
   jre_minimal,
   jdk_headless,
diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index 033a0c8a393a..870f7bf2ea8f 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index 284fcdc68cf4..e75a578ca1ea 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -1,4 +1,4 @@
-inputs@{
+{
   autoconf,
   automake,
   config,
@@ -28,8 +28,7 @@ let
     nccl
     ;
 
-  stdenv = throw "Use effectiveStdenv instead";
-  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 2150d13c1787..54038df2a01c 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   stdenv,
-  substitute,
-  fetchpatch,
   fetchurl,
   fetchFromGitHub,
   cmake,
diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
index dc2ae509e546..4da4e5341e66 100644
--- a/pkgs/by-name/ut/ut1999/package.nix
+++ b/pkgs/by-name/ut/ut1999/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  requireFile,
   autoPatchelfHook,
   undmg,
   fetchurl,
diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index fe0e48d2f95c..50562f42825b 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -14,7 +14,7 @@
   llvmPackages,
   R,
   rPackages,
-}@inputs:
+}:
 
 assert ncclSupport -> (cudaSupport && !cudaPackages.nccl.meta.unsupported);
 # Disable regular tests when building the R package
@@ -28,9 +28,8 @@ let
   # This ensures xgboost gets the correct libstdc++ when
   # built with cuda support. This may be removed once
   # #226165 rewrites cudaStdenv
-  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
   # Ensures we don't use the stdenv value by accident.
-  stdenv = throw "Use effectiveStdenv instead of stdenv in xgboost derivation.";
 in
 
 effectiveStdenv.mkDerivation rec {
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 8b60533add34..c7b363c8abbc 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  buildEnv,
   makeFontsConf,
   gnused,
   writeScript,
