From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unused `...` from package lambdas
Date: Wed, 27 Aug 2025 00:04:26 +0000
Message-ID: <437336.patch.b7bdf385a178@nixpkgs.nixlore.dev>
In-Reply-To: <437336@nixpkgs.nixlore.dev>
References: <437336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437336/commits/b7bdf385a17874808e4b3c4b26a01920ad344af9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

located with `rg '^ *\.\.\.$' -tnix -l pkgs | xargs grep @ -L | grep -E '/(default|package)\.nix$'`
---
 pkgs/applications/misc/tipp10/default.nix               | 1 -
 pkgs/by-name/ad/adl/package.nix                         | 1 -
 pkgs/by-name/al/alacritty-theme/package.nix             | 1 -
 pkgs/by-name/ap/aptakube/package.nix                    | 1 -
 pkgs/by-name/ar/ardugotools/package.nix                 | 1 -
 pkgs/by-name/au/autopsy/package.nix                     | 1 -
 pkgs/by-name/bo/bootloadhid/package.nix                 | 1 -
 pkgs/by-name/ck/ckdl/package.nix                        | 1 -
 pkgs/by-name/cu/cups-dymo/package.nix                   | 1 -
 pkgs/by-name/dd/ddh/package.nix                         | 1 -
 pkgs/by-name/di/diff-so-fancy/package.nix               | 1 -
 pkgs/by-name/fe/feishin/package.nix                     | 1 -
 pkgs/by-name/gd/gdevelop/package.nix                    | 1 -
 pkgs/by-name/he/helmsman/package.nix                    | 1 -
 pkgs/by-name/iz/izrss/package.nix                       | 1 -
 pkgs/by-name/ka/kara/package.nix                        | 1 -
 pkgs/by-name/li/libuldaq/package.nix                    | 1 -
 pkgs/by-name/ma/maildir-rank-addr/package.nix           | 1 -
 pkgs/by-name/ma/matrix-synapse/package.nix              | 1 -
 pkgs/by-name/me/memo/package.nix                        | 1 -
 pkgs/by-name/ml/mlvwm/package.nix                       | 1 -
 pkgs/by-name/mo/mongodb-compass/package.nix             | 1 -
 pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix        | 1 -
 pkgs/by-name/nu/nullidentdmod/package.nix               | 1 -
 pkgs/by-name/os/osxsnarf/package.nix                    | 1 -
 pkgs/by-name/ot/otel-desktop-viewer/package.nix         | 2 --
 pkgs/by-name/pa/pam-watchid/package.nix                 | 1 -
 pkgs/by-name/pi/pihole-web/package.nix                  | 1 -
 pkgs/by-name/pi/pihole/package.nix                      | 1 -
 pkgs/by-name/po/popfile/package.nix                     | 1 -
 pkgs/by-name/py/pyroscope/package.nix                   | 1 -
 pkgs/by-name/re/renode-unstable/package.nix             | 1 -
 pkgs/by-name/re/rex/package.nix                         | 1 -
 pkgs/by-name/rh/rHttp/package.nix                       | 1 -
 pkgs/by-name/rt/rtlcss/package.nix                      | 1 -
 pkgs/by-name/sc/scriptaculous/package.nix               | 1 -
 pkgs/by-name/se/serpent/package.nix                     | 1 -
 pkgs/by-name/sh/shortcat/package.nix                    | 1 -
 pkgs/by-name/sm/smarty3-i18n/package.nix                | 1 -
 pkgs/by-name/sm/smarty3/package.nix                     | 1 -
 pkgs/by-name/sp/spoofdpi/package.nix                    | 1 -
 pkgs/by-name/tc/tcld/package.nix                        | 1 -
 pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix  | 1 -
 pkgs/by-name/vi/viber/package.nix                       | 1 -
 pkgs/by-name/vt/vt323/package.nix                       | 1 -
 pkgs/by-name/wo/workout-tracker/package.nix             | 1 -
 pkgs/by-name/xc/xcodegen/package.nix                    | 1 -
 pkgs/by-name/z3/z3/package.nix                          | 1 -
 pkgs/by-name/zi/zip2hashcat/package.nix                 | 1 -
 pkgs/development/compilers/llvm/common/lldb/default.nix | 1 -
 pkgs/development/libraries/hyphen/default.nix           | 1 -
 pkgs/development/misc/resholve/default.nix              | 1 -
 pkgs/development/python-modules/pygtrie/default.nix     | 1 -
 pkgs/development/tools/misc/qtspim/default.nix          | 1 -
 54 files changed, 55 deletions(-)

diff --git a/pkgs/applications/misc/tipp10/default.nix b/pkgs/applications/misc/tipp10/default.nix
index 5a00508dc17f..f48ea45a44b5 100644
--- a/pkgs/applications/misc/tipp10/default.nix
+++ b/pkgs/applications/misc/tipp10/default.nix
@@ -7,7 +7,6 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
index 0412846962fc..220f092313a4 100644
--- a/pkgs/by-name/ad/adl/package.nix
+++ b/pkgs/by-name/ad/adl/package.nix
@@ -10,7 +10,6 @@
   perl,
   trackma,
   ueberzug,
-  ...
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "adl";
diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 7c9bc9db683f..beb9b72e2b17 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   unstableGitUpdater,
   stdenvNoCC,
-  ...
 }:
 
 stdenvNoCC.mkDerivation (self: {
diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index 2ff007fed528..63da4d74ea8e 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   callPackage,
-  ...
 }:
 let
   pname = "aptakube";
diff --git a/pkgs/by-name/ar/ardugotools/package.nix b/pkgs/by-name/ar/ardugotools/package.nix
index 2f87b74ef480..90a877a44788 100644
--- a/pkgs/by-name/ar/ardugotools/package.nix
+++ b/pkgs/by-name/ar/ardugotools/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  ...
 }:
 let
   version = "0.6.2";
diff --git a/pkgs/by-name/au/autopsy/package.nix b/pkgs/by-name/au/autopsy/package.nix
index 1eec7007d043..29da83e74d42 100644
--- a/pkgs/by-name/au/autopsy/package.nix
+++ b/pkgs/by-name/au/autopsy/package.nix
@@ -8,7 +8,6 @@
   jdk,
   findutils,
   sleuthkit,
-  ...
 }:
 let
   jdkWithJfx = jdk.override (
diff --git a/pkgs/by-name/bo/bootloadhid/package.nix b/pkgs/by-name/bo/bootloadhid/package.nix
index 302ee02cd917..738b20f7907b 100644
--- a/pkgs/by-name/bo/bootloadhid/package.nix
+++ b/pkgs/by-name/bo/bootloadhid/package.nix
@@ -3,7 +3,6 @@
   lib,
   libusb-compat-0_1,
   stdenv,
-  ...
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/ck/ckdl/package.nix b/pkgs/by-name/ck/ckdl/package.nix
index b584ef1d5589..65254375c634 100644
--- a/pkgs/by-name/ck/ckdl/package.nix
+++ b/pkgs/by-name/ck/ckdl/package.nix
@@ -5,7 +5,6 @@
   ninja,
   sphinx,
   python3Packages,
-  ...
 }:
 
 pkgs.stdenv.mkDerivation {
diff --git a/pkgs/by-name/cu/cups-dymo/package.nix b/pkgs/by-name/cu/cups-dymo/package.nix
index f1556eb1fd5c..19b6cbb00c48 100644
--- a/pkgs/by-name/cu/cups-dymo/package.nix
+++ b/pkgs/by-name/cu/cups-dymo/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   cups,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/dd/ddh/package.nix b/pkgs/by-name/dd/ddh/package.nix
index cae3407d21c5..d54f84c40c83 100644
--- a/pkgs/by-name/dd/ddh/package.nix
+++ b/pkgs/by-name/dd/ddh/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  ...
 }:
 rustPlatform.buildRustPackage rec {
   pname = "ddh";
diff --git a/pkgs/by-name/di/diff-so-fancy/package.nix b/pkgs/by-name/di/diff-so-fancy/package.nix
index 8fdb73636830..1313da02402d 100644
--- a/pkgs/by-name/di/diff-so-fancy/package.nix
+++ b/pkgs/by-name/di/diff-so-fancy/package.nix
@@ -7,7 +7,6 @@
   coreutils,
   fetchFromGitHub,
   makeWrapper,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 633339f976a7..b831f522d769 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -7,7 +7,6 @@
   darwin,
   copyDesktopItems,
   makeDesktopItem,
-  ...
 }:
 let
   pname = "feishin";
diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index ff966982eb68..44978f4a5c4d 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   callPackage,
-  ...
 }:
 let
   version = "5.5.239";
diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index f214e13d782c..b932bc721dfb 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  ...
 }:
 
 buildGoModule rec {
diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
index 2c96cd67cc06..3c7a25c7850d 100644
--- a/pkgs/by-name/iz/izrss/package.nix
+++ b/pkgs/by-name/iz/izrss/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  ...
 }:
 buildGoModule (finalAttrs: {
   pname = "izrss";
diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
index c5b67a62c9e5..13a897f24c85 100644
--- a/pkgs/by-name/ka/kara/package.nix
+++ b/pkgs/by-name/ka/kara/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   nix-update-script,
   kdePackages,
-  ...
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kara";
diff --git a/pkgs/by-name/li/libuldaq/package.nix b/pkgs/by-name/li/libuldaq/package.nix
index a0736e822e5f..81c561498b0b 100644
--- a/pkgs/by-name/li/libuldaq/package.nix
+++ b/pkgs/by-name/li/libuldaq/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   autoreconfHook,
   libusb1,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
index 4d3fd086e1e6..cdd4acff1887 100644
--- a/pkgs/by-name/ma/maildir-rank-addr/package.nix
+++ b/pkgs/by-name/ma/maildir-rank-addr/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  ...
 }:
 buildGoModule rec {
   pname = "maildir-rank-addr";
diff --git a/pkgs/by-name/ma/matrix-synapse/package.nix b/pkgs/by-name/ma/matrix-synapse/package.nix
index 26678a8da2d3..e1e8e264b1f8 100644
--- a/pkgs/by-name/ma/matrix-synapse/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse/package.nix
@@ -9,7 +9,6 @@
   ]
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform matrix-synapse-unwrapped.python.pkgs.systemd) "systemd",
   plugins ? [ ],
-  ...
 }:
 
 let
diff --git a/pkgs/by-name/me/memo/package.nix b/pkgs/by-name/me/memo/package.nix
index 5973477ffa2d..57a1028ac01a 100644
--- a/pkgs/by-name/me/memo/package.nix
+++ b/pkgs/by-name/me/memo/package.nix
@@ -8,7 +8,6 @@
   git,
   pandocSupport ? true,
   pandoc ? null,
-  ...
 }:
 
 assert pandocSupport -> pandoc != null;
diff --git a/pkgs/by-name/ml/mlvwm/package.nix b/pkgs/by-name/ml/mlvwm/package.nix
index 3ca10ed65d88..8c50cacc9c81 100644
--- a/pkgs/by-name/ml/mlvwm/package.nix
+++ b/pkgs/by-name/ml/mlvwm/package.nix
@@ -8,7 +8,6 @@
   libXpm,
   imake,
   installShellFiles,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index b18ca42c7b66..d72641d627a6 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   callPackage,
   lib,
-  ...
 }:
 
 let
diff --git a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
index 207e6533a345..21aa6abb88b2 100644
--- a/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
+++ b/pkgs/by-name/ne/nextjs-ollama-llm-ui/package.nix
@@ -10,7 +10,6 @@
   defaultPort ? 3000,
   # Where to find the Ollama service; this url gets baked into the Nix package
   ollamaUrl ? "http://127.0.0.1:11434",
-  ...
 }:
 
 let
diff --git a/pkgs/by-name/nu/nullidentdmod/package.nix b/pkgs/by-name/nu/nullidentdmod/package.nix
index fb7782df00ee..74f95fa9a6b7 100644
--- a/pkgs/by-name/nu/nullidentdmod/package.nix
+++ b/pkgs/by-name/nu/nullidentdmod/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/os/osxsnarf/package.nix b/pkgs/by-name/os/osxsnarf/package.nix
index d57c7523b53d..91ff370b4b9a 100644
--- a/pkgs/by-name/os/osxsnarf/package.nix
+++ b/pkgs/by-name/os/osxsnarf/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchFromGitHub,
   plan9port,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 1fd3594dcd56..94ba68db1262 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -2,12 +2,10 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   stdenv,
   apple-sdk,
   versionCheckHook,
   nix-update-script,
-  ...
 }:
 
 buildGoModule (finalAttrs: {
diff --git a/pkgs/by-name/pa/pam-watchid/package.nix b/pkgs/by-name/pa/pam-watchid/package.nix
index d6b75d59a5e8..6cedf0552c63 100644
--- a/pkgs/by-name/pa/pam-watchid/package.nix
+++ b/pkgs/by-name/pa/pam-watchid/package.nix
@@ -4,7 +4,6 @@
   swift,
   swiftpm,
   fetchFromGitHub,
-  ...
 }:
 
 swiftPackages.stdenv.mkDerivation {
diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
index 4edd33d4d3b8..bb578b18c10e 100644
--- a/pkgs/by-name/pi/pihole-web/package.nix
+++ b/pkgs/by-name/pi/pihole-web/package.nix
@@ -5,7 +5,6 @@
   pihole,
   pihole-ftl,
   procps,
-  ...
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
index 8037fd3113a9..152fc208643b 100644
--- a/pkgs/by-name/pi/pihole/package.nix
+++ b/pkgs/by-name/pi/pihole/package.nix
@@ -27,7 +27,6 @@
   systemd,
   util-linux,
   stateDir ? "/etc/pihole",
-  ...
 }:
 
 (resholve.mkDerivation rec {
diff --git a/pkgs/by-name/po/popfile/package.nix b/pkgs/by-name/po/popfile/package.nix
index 2189104b8f70..e0c7110bc07c 100644
--- a/pkgs/by-name/po/popfile/package.nix
+++ b/pkgs/by-name/po/popfile/package.nix
@@ -4,7 +4,6 @@
   fetchzip,
   makeWrapper,
   perlPackages,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index aa3269d674b1..d7396634b116 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -6,7 +6,6 @@
   versionCheckHook,
   installShellFiles,
   nix-update-script,
-  ...
 }:
 
 buildGoModule (finalAttrs: {
diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index d778a7c00fa8..6a2f03fd70d5 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   nix-update-script,
   renode,
-  ...
 }:
 renode.overrideAttrs (old: rec {
   pname = "renode-unstable";
diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
index d33789e9f37a..7179869edec2 100644
--- a/pkgs/by-name/re/rex/package.nix
+++ b/pkgs/by-name/re/rex/package.nix
@@ -7,7 +7,6 @@
   rsync,
   which,
   installShellFiles,
-  ...
 }:
 perlPackages.buildPerlPackage rec {
   pname = "Rex";
diff --git a/pkgs/by-name/rh/rHttp/package.nix b/pkgs/by-name/rh/rHttp/package.nix
index fb2fe3e5c3f1..715a444ee1ea 100644
--- a/pkgs/by-name/rh/rHttp/package.nix
+++ b/pkgs/by-name/rh/rHttp/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  ...
 }:
 buildGoModule {
   pname = "rHttp";
diff --git a/pkgs/by-name/rt/rtlcss/package.nix b/pkgs/by-name/rt/rtlcss/package.nix
index 8e39dc0c959d..43c1cc0fac72 100644
--- a/pkgs/by-name/rt/rtlcss/package.nix
+++ b/pkgs/by-name/rt/rtlcss/package.nix
@@ -2,7 +2,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   lib,
-  ...
 }:
 
 buildNpmPackage rec {
diff --git a/pkgs/by-name/sc/scriptaculous/package.nix b/pkgs/by-name/sc/scriptaculous/package.nix
index dc2d4f0c811c..caec81d4cf05 100644
--- a/pkgs/by-name/sc/scriptaculous/package.nix
+++ b/pkgs/by-name/sc/scriptaculous/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   unzip,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/se/serpent/package.nix b/pkgs/by-name/se/serpent/package.nix
index a121a4826d6e..a002ca38ab50 100644
--- a/pkgs/by-name/se/serpent/package.nix
+++ b/pkgs/by-name/se/serpent/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/sh/shortcat/package.nix b/pkgs/by-name/sh/shortcat/package.nix
index b8022c3fcc7a..a7d592625636 100644
--- a/pkgs/by-name/sh/shortcat/package.nix
+++ b/pkgs/by-name/sh/shortcat/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   unzip,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/sm/smarty3-i18n/package.nix b/pkgs/by-name/sm/smarty3-i18n/package.nix
index cd7e2ac511c8..579b1f7e5083 100644
--- a/pkgs/by-name/sm/smarty3-i18n/package.nix
+++ b/pkgs/by-name/sm/smarty3-i18n/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/sm/smarty3/package.nix b/pkgs/by-name/sm/smarty3/package.nix
index 1e0b41001e6c..c4fd8f175901 100644
--- a/pkgs/by-name/sm/smarty3/package.nix
+++ b/pkgs/by-name/sm/smarty3/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
index 1b7d67f8cd36..8f029500391c 100644
--- a/pkgs/by-name/sp/spoofdpi/package.nix
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  ...
 }:
 
 buildGoModule rec {
diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
index e47f452cfb68..eb093842494b 100644
--- a/pkgs/by-name/tc/tcld/package.nix
+++ b/pkgs/by-name/tc/tcld/package.nix
@@ -6,7 +6,6 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
-  ...
 }:
 
 buildGoModule (finalAttrs: {
diff --git a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
index a961b337e5ae..6fcbd0a1b5ca 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index b470335816c0..a2847e7d5206 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -38,7 +38,6 @@
   xorg,
   zlib,
   zstd,
-  ...
 }:
 
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/vt/vt323/package.nix b/pkgs/by-name/vt/vt323/package.nix
index 865b11b077ec..5f7fb67da98a 100644
--- a/pkgs/by-name/vt/vt323/package.nix
+++ b/pkgs/by-name/vt/vt323/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index 5fcb984d0668..51eb3c956e32 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
-  ...
 }:
 let
   pname = "workout-tracker";
diff --git a/pkgs/by-name/xc/xcodegen/package.nix b/pkgs/by-name/xc/xcodegen/package.nix
index 85a39c3baa0d..24dda3eb9c97 100644
--- a/pkgs/by-name/xc/xcodegen/package.nix
+++ b/pkgs/by-name/xc/xcodegen/package.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
-  ...
 }:
 
 let
diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index a173b7b31d5d..4d56cbb93755 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -18,7 +18,6 @@
   ninja,
   testers,
   useCmakeBuild ? (!ocamlBindings), # TODO: remove gnu make build once cmake supports ocaml
-  ...
 }:
 
 assert pythonBindings -> !stdenv.hostPlatform.isStatic;
diff --git a/pkgs/by-name/zi/zip2hashcat/package.nix b/pkgs/by-name/zi/zip2hashcat/package.nix
index 1c18f21a9914..000c8a0634fd 100644
--- a/pkgs/by-name/zi/zip2hashcat/package.nix
+++ b/pkgs/by-name/zi/zip2hashcat/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  ...
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 06ff51064060..c470536bc935 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -28,7 +28,6 @@
   fetchpatch,
   fetchpatch2,
   replaceVars,
-  ...
 }:
 
 let
diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
index daa3f86b2e6d..88fa4970da4c 100644
--- a/pkgs/development/libraries/hyphen/default.nix
+++ b/pkgs/development/libraries/hyphen/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   perl,
-  ...
 }:
 
 let
diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index 93df52f2b477..d04350f44364 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -2,7 +2,6 @@
   lib,
   pkgsBuildHost,
   resholve,
-  ...
 }:
 
 let
diff --git a/pkgs/development/python-modules/pygtrie/default.nix b/pkgs/development/python-modules/pygtrie/default.nix
index 4f4743f04f33..68f76e9a9d59 100644
--- a/pkgs/development/python-modules/pygtrie/default.nix
+++ b/pkgs/development/python-modules/pygtrie/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  ...
 }:
 buildPythonPackage rec {
   pname = "pygtrie";
diff --git a/pkgs/development/tools/misc/qtspim/default.nix b/pkgs/development/tools/misc/qtspim/default.nix
index 1108cddc740e..c9f2902780bc 100644
--- a/pkgs/development/tools/misc/qtspim/default.nix
+++ b/pkgs/development/tools/misc/qtspim/default.nix
@@ -8,7 +8,6 @@
   qmake,
   bison,
   flex,
-  ...
 }:
 stdenv.mkDerivation {
   pname = "qtspim";
