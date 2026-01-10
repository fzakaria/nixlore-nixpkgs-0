From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/ngi: drop
Date: Sat, 10 Jan 2026 21:34:40 +0000
Message-ID: <478830.patch.15819e2092f5@nixpkgs.nixlore.dev>
In-Reply-To: <478830@nixpkgs.nixlore.dev>
References: <478830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478830/commits/15819e2092f5b161d6c68de1c27490f6a9a940e5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                           | 13 -------------
 nixos/modules/services/security/reaction.nix        | 11 ++++-------
 nixos/modules/services/web-apps/peertube-runner.nix |  2 --
 nixos/tests/blint.nix                               |  9 +++------
 nixos/tests/corteza.nix                             |  1 -
 nixos/tests/dep-scan.nix                            |  9 +++------
 nixos/tests/mitmproxy.nix                           |  1 -
 nixos/tests/nominatim.nix                           |  2 +-
 nixos/tests/reaction-firewall.nix                   | 11 ++++-------
 nixos/tests/reaction.nix                            | 11 ++++-------
 nixos/tests/taler/tests/basic.nix                   |  3 ---
 nixos/tests/web-apps/peertube.nix                   |  2 +-
 .../vscode/extensions/teamtype.teamtype/default.nix |  1 -
 pkgs/by-name/ae/aerogramme/package.nix              |  1 -
 pkgs/by-name/ag/agorakit/package.nix                |  1 -
 pkgs/by-name/al/alive2/package.nix                  |  1 -
 pkgs/by-name/ar/arcan/package.nix                   |  1 -
 pkgs/by-name/ar/arpa2-leaf/package.nix              |  1 -
 pkgs/by-name/au/autobase/package.nix                |  1 -
 pkgs/by-name/bl/blink-qt/package.nix                |  1 -
 pkgs/by-name/bl/blint/package.nix                   |  1 -
 pkgs/by-name/br/briar-desktop/package.nix           |  1 -
 pkgs/by-name/cn/cnsprcy/package.nix                 |  1 -
 pkgs/by-name/co/corestore/package.nix               |  1 -
 pkgs/by-name/co/corteza/package.nix                 |  1 -
 pkgs/by-name/de/dep-scan/package.nix                |  1 -
 pkgs/by-name/do/dokieli/package.nix                 |  1 -
 pkgs/by-name/eq/equihash/package.nix                |  1 -
 pkgs/by-name/fr/freediameter/package.nix            |  1 -
 pkgs/by-name/ga/galene/package.nix                  |  1 -
 pkgs/by-name/gn/gnunet-messenger-cli/package.nix    |  1 -
 pkgs/by-name/gn/gnunet/package.nix                  |  1 -
 pkgs/by-name/ho/holo-cli/package.nix                |  1 -
 pkgs/by-name/ho/holo-daemon/package.nix             |  1 -
 pkgs/by-name/hy/hyperbeam/package.nix               |  1 -
 pkgs/by-name/hy/hyperblobs/package.nix              |  1 -
 pkgs/by-name/hy/hypercore/package.nix               |  1 -
 pkgs/by-name/hy/hyperswarm/package.nix              |  1 -
 pkgs/by-name/ic/icestudio/package.nix               |  1 -
 pkgs/by-name/in/inko/package.nix                    |  1 -
 pkgs/by-name/iv/ivm/package.nix                     |  1 -
 pkgs/by-name/ja/jaq/package.nix                     |  1 -
 pkgs/by-name/ka/kaidan/package.nix                  |  1 -
 pkgs/by-name/ki/kikit/default.nix                   |  1 -
 pkgs/by-name/lc/lctime/package.nix                  |  1 -
 pkgs/by-name/li/lib25519/package.nix                |  1 -
 pkgs/by-name/li/libeufin/package.nix                |  1 -
 pkgs/by-name/li/libgdstk/package.nix                |  1 -
 pkgs/by-name/li/libgnunetchat/package.nix           |  1 -
 pkgs/by-name/li/libks/package.nix                   |  1 -
 pkgs/by-name/li/libopaque/package.nix               |  1 -
 pkgs/by-name/li/liboprf/package.nix                 |  1 -
 pkgs/by-name/li/librecast/package.nix               |  1 -
 pkgs/by-name/li/libxeddsa/package.nix               |  1 -
 pkgs/by-name/li/lillydap/package.nix                |  1 -
 pkgs/by-name/mi/misskey/package.nix                 |  1 -
 pkgs/by-name/mo/mox/package.nix                     |  1 -
 pkgs/by-name/na/naja/package.nix                    |  1 -
 pkgs/by-name/no/nominatim-ui/package.nix            |  1 -
 pkgs/by-name/no/nominatim/nominatim-api.nix         |  1 -
 pkgs/by-name/no/nominatim/package.nix               |  1 -
 pkgs/by-name/ok/oku/package.nix                     |  1 -
 pkgs/by-name/om/omnom/package.nix                   |  1 -
 pkgs/by-name/ow/owi/package.nix                     |  1 -
 pkgs/by-name/pi/pixelfed/package.nix                |  1 -
 pkgs/by-name/pw/pwdsphinx/package.nix               |  1 -
 pkgs/by-name/qu/quick-sasl/package.nix              |  1 -
 pkgs/by-name/ra/raylib/package.nix                  |  1 -
 pkgs/by-name/re/re-isearch/package.nix              |  1 -
 pkgs/by-name/re/reaction/package.nix                |  1 -
 pkgs/by-name/ro/rosenpass/package.nix               |  1 -
 pkgs/by-name/sc/scion-bootstrapper/package.nix      |  1 -
 pkgs/by-name/sc/scion/package.nix                   |  1 -
 pkgs/by-name/se/servo/package.nix                   |  1 -
 pkgs/by-name/sl/slipshow/package.nix                |  1 -
 pkgs/by-name/sn/sniffnet/package.nix                |  1 -
 pkgs/by-name/so/sofia_sip/package.nix               |  1 -
 pkgs/by-name/st/steamworks/package.nix              |  1 -
 pkgs/by-name/st/stract/package.nix                  |  1 -
 pkgs/by-name/sy/sylk/package.nix                    |  1 -
 pkgs/by-name/sy/sylkserver/package.nix              |  1 -
 pkgs/by-name/ta/taldir/package.nix                  |  1 -
 pkgs/by-name/ta/taler-challenger/package.nix        |  1 -
 pkgs/by-name/ta/taler-depolymerization/package.nix  |  1 -
 pkgs/by-name/ta/taler-exchange/package.nix          |  1 -
 pkgs/by-name/ta/taler-mdb/package.nix               |  1 -
 pkgs/by-name/ta/taler-merchant/package.nix          |  1 -
 pkgs/by-name/ta/taler-sync/package.nix              |  1 -
 pkgs/by-name/ta/taler-twister/package.nix           |  1 -
 pkgs/by-name/ta/taler-wallet-core/package.nix       |  1 -
 pkgs/by-name/te/teamtype/package.nix                |  1 -
 pkgs/by-name/tl/tlspool/package.nix                 |  1 -
 pkgs/by-name/ts/tslib/package.nix                   |  1 -
 pkgs/by-name/um/umap/package.nix                    |  1 -
 pkgs/by-name/yf/yffi/package.nix                    |  1 -
 pkgs/development/libraries/spandsp/common.nix       |  1 -
 .../python-modules/cryptodatahub/default.nix        |  1 -
 .../python-modules/cryptolyzer/default.nix          |  1 -
 .../python-modules/cryptoparser/default.nix         |  1 -
 .../python-modules/django-cache-memoize/default.nix |  1 -
 .../development/python-modules/dmt-core/default.nix |  1 -
 .../python-modules/doubleratchet/default.nix        |  1 -
 .../python-modules/ds-analysis-lib/default.nix      |  1 -
 .../python-modules/ds-reporting-lib/default.nix     |  1 -
 .../python-modules/ds-server-lib/default.nix        |  1 -
 .../python-modules/ds-xbom-lib/default.nix          |  1 -
 pkgs/development/python-modules/gdstk/default.nix   |  1 -
 .../python-modules/highctidh/default.nix            |  1 -
 .../python-modules/lb-matching-tools/default.nix    |  1 -
 .../python-modules/liberty-parser/default.nix       |  1 -
 .../python-modules/liblistenbrainz/default.nix      |  1 -
 pkgs/development/python-modules/msrplib/default.nix |  3 ---
 pkgs/development/python-modules/omemo/default.nix   |  1 -
 pkgs/development/python-modules/opaque/default.nix  |  1 -
 pkgs/development/python-modules/otr/default.nix     |  3 ---
 .../python-modules/pluralizer/default.nix           |  1 -
 pkgs/development/python-modules/plyer/default.nix   |  3 ---
 .../python-modules/pyequihash/default.nix           |  1 -
 pkgs/development/python-modules/pyoprf/default.nix  |  1 -
 .../python-modules/python3-application/default.nix  |  1 -
 .../python-modules/python3-sipsimple/default.nix    |  1 -
 .../requests-http-message-signatures/default.nix    |  1 -
 pkgs/development/python-modules/sat-tmp/default.nix |  1 -
 pkgs/development/python-modules/troi/default.nix    |  1 -
 pkgs/development/python-modules/twomemo/default.nix |  1 -
 .../python-modules/typesense/default.nix            |  1 -
 .../python-modules/urwid-satext/default.nix         |  1 -
 pkgs/development/python-modules/wokkel/default.nix  |  1 -
 pkgs/development/python-modules/x3dh/default.nix    |  1 -
 pkgs/development/python-modules/xcaplib/default.nix |  1 -
 pkgs/development/python-modules/xeddsa/default.nix  |  1 -
 131 files changed, 20 insertions(+), 180 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..680dd969ead0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -724,19 +724,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  ngi = {
-    members = [
-      eljamm
-      ethancedwards8
-      fricklerhandwerk
-      OPNA2608
-      prince213
-      wegank
-    ];
-    scope = "Maintain NGI-supported software.";
-    shortName = "NGI";
-  };
-
   nim = {
     github = "nim";
     enableFeatureFreezePing = true;
diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
index 1edf4bcc698d..c6c9a5830be7 100644
--- a/nixos/modules/services/security/reaction.nix
+++ b/nixos/modules/services/security/reaction.nix
@@ -200,11 +200,8 @@ in
       environment.systemPackages = [ cfg.package ];
     };
 
-  meta.maintainers =
-    with lib.maintainers;
-    [
-      ppom
-      phanirithvij
-    ]
-    ++ lib.teams.ngi.members;
+  meta.maintainers = with lib.maintainers; [
+    ppom
+    phanirithvij
+  ];
 }
diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
index 0aae8e558825..df6d80fed816 100644
--- a/nixos/modules/services/web-apps/peertube-runner.nix
+++ b/nixos/modules/services/web-apps/peertube-runner.nix
@@ -251,6 +251,4 @@ in
       ${cfg.group} = { };
     };
   };
-
-  meta.maintainers = lib.teams.ngi.members;
 }
diff --git a/nixos/tests/blint.nix b/nixos/tests/blint.nix
index ea0a14cb4b1f..832d3d9f7999 100644
--- a/nixos/tests/blint.nix
+++ b/nixos/tests/blint.nix
@@ -7,12 +7,9 @@
 {
   name = "owasp blint test";
 
-  meta.maintainers =
-    with lib;
-    [
-      maintainers.ethancedwards8
-    ]
-    ++ teams.ngi.members;
+  meta.maintainers = with lib; [
+    maintainers.ethancedwards8
+  ];
 
   nodes.machine = {
     environment.systemPackages = with pkgs; [
diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
index 35b19a74ef9b..377073fc0d84 100644
--- a/nixos/tests/corteza.nix
+++ b/nixos/tests/corteza.nix
@@ -4,7 +4,6 @@ let
 in
 {
   name = "corteza";
-  meta.maintainers = lib.teams.ngi.members;
 
   nodes.machine = {
     services.corteza = {
diff --git a/nixos/tests/dep-scan.nix b/nixos/tests/dep-scan.nix
index 8d7bdde8578e..1ac5da1d2cd3 100644
--- a/nixos/tests/dep-scan.nix
+++ b/nixos/tests/dep-scan.nix
@@ -7,12 +7,9 @@
 {
   name = "owasp dep-scan test";
 
-  meta.maintainers =
-    with lib;
-    [
-      maintainers.ethancedwards8
-    ]
-    ++ teams.ngi.members;
+  meta.maintainers = with lib; [
+    maintainers.ethancedwards8
+  ];
 
   nodes.machine = {
     environment.systemPackages = with pkgs; [
diff --git a/nixos/tests/mitmproxy.nix b/nixos/tests/mitmproxy.nix
index 1a3d98d7fcf2..95d67c421144 100644
--- a/nixos/tests/mitmproxy.nix
+++ b/nixos/tests/mitmproxy.nix
@@ -9,7 +9,6 @@ let
 in
 {
   name = "mitmproxy";
-  meta.maintainers = lib.teams.ngi.members;
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
index 4294d04fe880..baddb788473d 100644
--- a/nixos/tests/nominatim.nix
+++ b/nixos/tests/nominatim.nix
@@ -10,7 +10,7 @@ in
 {
   name = "nominatim";
   meta = {
-    maintainers = with lib.teams; geospatial.members ++ ngi.members;
+    maintainers = with lib.teams; geospatial.members;
   };
 
   nodes = {
diff --git a/nixos/tests/reaction-firewall.nix b/nixos/tests/reaction-firewall.nix
index a3d46cbfda8d..dba5698c67b2 100644
--- a/nixos/tests/reaction-firewall.nix
+++ b/nixos/tests/reaction-firewall.nix
@@ -69,11 +69,8 @@
   # - run_tests()
   interactive.sshBackdoor.enable = true; # ssh -o User=root vsock%3
 
-  meta.maintainers =
-    with lib.maintainers;
-    [
-      ppom
-      phanirithvij
-    ]
-    ++ lib.teams.ngi.members;
+  meta.maintainers = with lib.maintainers; [
+    ppom
+    phanirithvij
+  ];
 }
diff --git a/nixos/tests/reaction.nix b/nixos/tests/reaction.nix
index 730c230e4226..4e204251eaab 100644
--- a/nixos/tests/reaction.nix
+++ b/nixos/tests/reaction.nix
@@ -100,11 +100,8 @@
       ];
     };
 
-  meta.maintainers =
-    with lib.maintainers;
-    [
-      ppom
-      phanirithvij
-    ]
-    ++ lib.teams.ngi.members;
+  meta.maintainers = with lib.maintainers; [
+    ppom
+    phanirithvij
+  ];
 }
diff --git a/nixos/tests/taler/tests/basic.nix b/nixos/tests/taler/tests/basic.nix
index ec9f592269a9..bb63f2df706e 100644
--- a/nixos/tests/taler/tests/basic.nix
+++ b/nixos/tests/taler/tests/basic.nix
@@ -12,9 +12,6 @@ import ../../make-test-python.nix (
     # - run_tests()
 
     name = "GNU Taler Basic Test";
-    meta = {
-      maintainers = lib.teams.ngi.members;
-    };
 
     # Taler components virtual-machine nodes
     nodes = {
diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
index 812a3adfd3dd..5e892f1c9e10 100644
--- a/nixos/tests/web-apps/peertube.nix
+++ b/nixos/tests/web-apps/peertube.nix
@@ -9,7 +9,7 @@ import ../make-test-python.nix (
   in
   {
     name = "peertube";
-    meta.maintainers = with lib.maintainers; [ izorkin ] ++ lib.teams.ngi.members;
+    meta.maintainers = with lib.maintainers; [ izorkin ];
 
     nodes = {
       database = {
diff --git a/pkgs/applications/editors/vscode/extensions/teamtype.teamtype/default.nix b/pkgs/applications/editors/vscode/extensions/teamtype.teamtype/default.nix
index 67356471a408..1e98b1e6ad4e 100644
--- a/pkgs/applications/editors/vscode/extensions/teamtype.teamtype/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/teamtype.teamtype/default.nix
@@ -17,6 +17,5 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://github.com/teamtype/teamtype/tree/main/vscode-plugin";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index c3699568f8fd..22ca396bc24d 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -42,7 +42,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://aerogramme.deuxfleurs.fr/";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [ supinie ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "aerogramme";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index 6cb3ee05791b..9fc2bfaffd1e 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -39,6 +39,5 @@ php82.buildComposerProject2 (finalAttrs: {
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ shogo ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index ce354f694c1c..9e6d9a2d8b72 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -67,7 +67,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ shogo ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "alive";
   };
 })
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 0f723a613e20..924a057864da 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -199,7 +199,6 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     maintainers = [ ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ar/arpa2-leaf/package.nix b/pkgs/by-name/ar/arpa2-leaf/package.nix
index 3881c6094014..11c10e8362b8 100644
--- a/pkgs/by-name/ar/arpa2-leaf/package.nix
+++ b/pkgs/by-name/ar/arpa2-leaf/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/arpa2/leaf";
     changelog = "https://gitlab.com/arpa2/leaf/-/blob/v${finalAttrs.version}/CHANGES";
     license = lib.licenses.bsd2;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
index 19e980c209ee..525f6d25584f 100644
--- a/pkgs/by-name/au/autobase/package.nix
+++ b/pkgs/by-name/au/autobase/package.nix
@@ -38,6 +38,5 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/holepunchto/autobase";
     license = lib.licenses.mit;
     maintainers = [ ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index e5667fcdebfb..2ac5252e4933 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -78,7 +78,6 @@ python3Packages.buildPythonApplication rec {
     downloadPage = "https://github.com/agprojects/blink-qt";
     changelog = "https://github.com/AGProjects/blink-qt/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     mainProgram = "blink";
   };
diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index d5cb89843651..c512bc2aec3d 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -68,7 +68,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "blint";
   };
 }
diff --git a/pkgs/by-name/br/briar-desktop/package.nix b/pkgs/by-name/br/briar-desktop/package.nix
index 6f12ea12bb0b..04256da41dc5 100644
--- a/pkgs/by-name/br/briar-desktop/package.nix
+++ b/pkgs/by-name/br/briar-desktop/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
       onny
       supinie
     ];
-    teams = with lib.teams; [ ngi ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
index 4e4f8778bef4..91a621bbe814 100644
--- a/pkgs/by-name/cn/cnsprcy/package.nix
+++ b/pkgs/by-name/cn/cnsprcy/package.nix
@@ -33,7 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       supinie
       oluchitheanalyst
     ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "cnspr";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/co/corestore/package.nix b/pkgs/by-name/co/corestore/package.nix
index d8824357fb81..63152086a2d7 100644
--- a/pkgs/by-name/co/corestore/package.nix
+++ b/pkgs/by-name/co/corestore/package.nix
@@ -34,6 +34,5 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/holepunchto/corestore";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ themadbit ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
index 072f8d9b14fb..1ac45d343c75 100644
--- a/pkgs/by-name/co/corteza/package.nix
+++ b/pkgs/by-name/co/corteza/package.nix
@@ -29,7 +29,6 @@ let
     changelog = "https://docs.cortezaproject.org/corteza-docs/${lib.versions.majorMinor version}/changelog/index.html";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ prince213 ];
-    teams = with lib.teams; [ ngi ];
   };
 
   mkWebApp =
diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index f0dd5f01897f..8f9a0120c550 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -78,7 +78,6 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/owasp-dep-scan/dep-scan/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "dep-scan";
   };
 }
diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 33fe4b003c83..466511d414d3 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ shogo ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "dokieli";
   };
 })
diff --git a/pkgs/by-name/eq/equihash/package.nix b/pkgs/by-name/eq/equihash/package.nix
index f1cb8668978c..22ec70779785 100644
--- a/pkgs/by-name/eq/equihash/package.nix
+++ b/pkgs/by-name/eq/equihash/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Memory-hard PoW with fast verification";
     homepage = "https://github.com/stef/equihash/";
     license = lib.licenses.cc0;
-    teams = [ lib.teams.ngi ];
     # ld -z not available on darwin
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 2c6f7e16c770..8dba5c0d1c53 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/freeDiameter/freeDiameter";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index c4fcffc2c263..3bfa81fa803a 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -48,7 +48,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/jech/galene/raw/${finalAttrs.src.tag}/CHANGES";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    teams = [ lib.teams.ngi ];
     maintainers = with lib.maintainers; [
       rgrunbla
       erdnaxe
diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
index 9db6de9f2a34..9f9f07db4c54 100644
--- a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
+++ b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.gnunet.org/messenger-cli.git";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ lib.maintainers.ethancedwards8 ];
     mainProgram = "gnunet-messenger-cli";
   };
diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index b9e3204ca23a..5bf3ff9179e4 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -125,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gnunet.org/";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ pstn ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.unix;
     changelog = "https://git.gnunet.org/gnunet.git/tree/ChangeLog?h=v${finalAttrs.version}";
     # meson: "Can not run test applications in this cross environment." (for dane_verify_crt_raw)
diff --git a/pkgs/by-name/ho/holo-cli/package.nix b/pkgs/by-name/ho/holo-cli/package.nix
index e3efcf600528..17126a647b8c 100644
--- a/pkgs/by-name/ho/holo-cli/package.nix
+++ b/pkgs/by-name/ho/holo-cli/package.nix
@@ -38,7 +38,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Holo` Command Line Interface";
     homepage = "https://github.com/holo-routing/holo-cli";
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ themadbit ];
     license = lib.licenses.mit;
     mainProgram = "holo-cli";
diff --git a/pkgs/by-name/ho/holo-daemon/package.nix b/pkgs/by-name/ho/holo-daemon/package.nix
index 10b86b93b7a1..9d808246baa0 100644
--- a/pkgs/by-name/ho/holo-daemon/package.nix
+++ b/pkgs/by-name/ho/holo-daemon/package.nix
@@ -39,7 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "`holo` daemon that provides the routing protocols, tools and policies";
     homepage = "https://github.com/holo-routing/holo";
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ themadbit ];
     license = lib.licenses.mit;
     mainProgram = "holod";
diff --git a/pkgs/by-name/hy/hyperbeam/package.nix b/pkgs/by-name/hy/hyperbeam/package.nix
index 05503e38491c..a6f72c380816 100644
--- a/pkgs/by-name/hy/hyperbeam/package.nix
+++ b/pkgs/by-name/hy/hyperbeam/package.nix
@@ -32,7 +32,6 @@ buildNpmPackage (finalAttrs: {
     mainProgram = "hyperbeam";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ davhau ];
   };
 })
diff --git a/pkgs/by-name/hy/hyperblobs/package.nix b/pkgs/by-name/hy/hyperblobs/package.nix
index e26eceaad46a..7c5eb5392934 100644
--- a/pkgs/by-name/hy/hyperblobs/package.nix
+++ b/pkgs/by-name/hy/hyperblobs/package.nix
@@ -41,7 +41,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/holepunchto/hyperblobs";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
index c2a7bac4121d..189215ee42d8 100644
--- a/pkgs/by-name/hy/hypercore/package.nix
+++ b/pkgs/by-name/hy/hypercore/package.nix
@@ -34,7 +34,6 @@ buildNpmPackage (finalAttrs: {
     description = "Secure, distributed append-only log";
     homepage = "https://github.com/holepunchto/hypercore";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ lib.maintainers.goodylove ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/hy/hyperswarm/package.nix b/pkgs/by-name/hy/hyperswarm/package.nix
index a516c5ae40b9..275caa4c9fa1 100644
--- a/pkgs/by-name/hy/hyperswarm/package.nix
+++ b/pkgs/by-name/hy/hyperswarm/package.nix
@@ -35,7 +35,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/holepunchto/hyperswarm";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
index 8bc424022690..9d09ff8cd876 100644
--- a/pkgs/by-name/ic/icestudio/package.nix
+++ b/pkgs/by-name/ic/icestudio/package.nix
@@ -120,7 +120,6 @@ buildNpmPackage rec {
       rcoeurjoly
       amerino
     ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "icestudio";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
index edcfe47691ab..eaca54fb7fc6 100644
--- a/pkgs/by-name/in/inko/package.nix
+++ b/pkgs/by-name/in/inko/package.nix
@@ -69,7 +69,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://inko-lang.org/";
     license = lib.licenses.mpl20;
     maintainers = [ lib.maintainers.feathecutie ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     mainProgram = "inko";
   };
diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
index d27d928130dd..5f1677c7c118 100644
--- a/pkgs/by-name/iv/ivm/package.nix
+++ b/pkgs/by-name/iv/ivm/package.nix
@@ -60,7 +60,6 @@ rustPlatform.buildRustPackage (finalAttr: {
     homepage = "https://github.com/inko-lang/ivm";
     license = lib.licenses.mpl20;
     maintainers = [ lib.maintainers.feathecutie ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     mainProgram = "ivm";
   };
diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 177f98179091..409034d1baca 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -69,7 +69,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/01mf02/jaq";
     changelog = "https://github.com/01mf02/jaq/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    teams = [ lib.teams.ngi ];
     maintainers = with lib.maintainers; [
       siraben
     ];
diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index cca4bfed4d03..f99d73a74be2 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-40
     ];
     maintainers = with lib.maintainers; [ astro ];
-    teams = with lib.teams; [ ngi ];
     platforms = with lib.platforms; linux;
   };
 })
diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 86a51a1cac54..ec14a101e9df 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -106,7 +106,6 @@ buildPythonApplication rec {
       jfly
       matusf
     ];
-    teams = with lib.teams; [ ngi ];
     license = lib.licenses.mit;
   };
 }
diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
index ceaa45443ccd..3a0dd8033c69 100644
--- a/pkgs/by-name/lc/lctime/package.nix
+++ b/pkgs/by-name/lc/lctime/package.nix
@@ -95,7 +95,6 @@ python3Packages.buildPythonApplication rec {
       cc0
     ];
     maintainers = with lib.maintainers; [ eljamm ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "lctime";
   };
 }
diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 0cd67b7b9451..faf3d4c4eaee 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -83,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
       imadnyc
       jleightcap
     ];
-    teams = with lib.teams; [ ngi ];
     # This supports whatever platforms libcpucycles supports
     inherit (libcpucycles.meta) platforms;
   };
diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
index b0ef18dea909..6405b92b4f3e 100644
--- a/pkgs/by-name/li/libeufin/package.nix
+++ b/pkgs/by-name/li/libeufin/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Integration and sandbox testing for FinTech APIs and data formats";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ atemu ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "libeufin-bank";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
diff --git a/pkgs/by-name/li/libgdstk/package.nix b/pkgs/by-name/li/libgdstk/package.nix
index bf2fe954b030..2f3f06b3eb62 100644
--- a/pkgs/by-name/li/libgdstk/package.nix
+++ b/pkgs/by-name/li/libgdstk/package.nix
@@ -46,6 +46,5 @@ stdenv.mkDerivation (finalAttrs: {
       eljamm
       gonsolo
     ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
index 01b94d9b6719..95e3a1d0ad4a 100644
--- a/pkgs/by-name/li/libgnunetchat/package.nix
+++ b/pkgs/by-name/li/libgnunetchat/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.gnunet.org/libgnunetchat.git/plain/ChangeLog?h=v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ lib.maintainers.ethancedwards8 ];
   };
 })
diff --git a/pkgs/by-name/li/libks/package.nix b/pkgs/by-name/li/libks/package.nix
index 35d17fcd4efb..1d97f33ce592 100644
--- a/pkgs/by-name/li/libks/package.nix
+++ b/pkgs/by-name/li/libks/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation rec {
     description = "Foundational support for signalwire C products";
     homepage = "https://github.com/signalwire/libks";
     maintainers = with lib.maintainers; [ misuzu ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
diff --git a/pkgs/by-name/li/libopaque/package.nix b/pkgs/by-name/li/libopaque/package.nix
index f348997dd8d3..65187fd20014 100644
--- a/pkgs/by-name/li/libopaque/package.nix
+++ b/pkgs/by-name/li/libopaque/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/stef/libopaque/";
     changelog = "https://github.com/stef/libopaque/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "libopaque" ];
   };
diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
index 30e0c77c65c6..7b2a752eee8b 100644
--- a/pkgs/by-name/li/liboprf/package.nix
+++ b/pkgs/by-name/li/liboprf/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/stef/liboprf";
     changelog = "https://github.com/stef/liboprf/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/librecast/package.nix b/pkgs/by-name/li/librecast/package.nix
index 09788ebe8f46..1c652edb2757 100644
--- a/pkgs/by-name/li/librecast/package.nix
+++ b/pkgs/by-name/li/librecast/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
       jasonodoom
       jleightcap
     ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.gnu;
   };
 })
diff --git a/pkgs/by-name/li/libxeddsa/package.nix b/pkgs/by-name/li/libxeddsa/package.nix
index fbc4e4224650..5b2d92e94242 100644
--- a/pkgs/by-name/li/libxeddsa/package.nix
+++ b/pkgs/by-name/li/libxeddsa/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Syndace/libxeddsa";
     changelog = "https://github.com/Syndace/libxeddsa/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/li/lillydap/package.nix b/pkgs/by-name/li/lillydap/package.nix
index 115673095020..cd30bc8d8f77 100644
--- a/pkgs/by-name/li/lillydap/package.nix
+++ b/pkgs/by-name/li/lillydap/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/arpa2/lillydap";
     changelog = "https://gitlab.com/arpa2/lillydap/-/blob/v${finalAttrs.version}/CHANGES";
     license = lib.licenses.bsd2;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index d9fa43dc2963..b3d7cfb296af 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -148,7 +148,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://misskey-hub.net/";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.feathecutie ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
     mainProgram = "misskey";
   };
diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index bf9d26a53fdb..94b02ee2b61a 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -39,6 +39,5 @@ buildGoModule (finalAttrs: {
       dit7ya
       kotatsuyaki
     ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 97a06283fdef..6d7e7aa344b2 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Structural Netlist API (and more) for EDA post synthesis flow development";
     homepage = "https://github.com/najaeda/naja";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.ngi ];
     mainProgram = "naja_edit";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
index 2efa4b66b1e8..7b8c2c978cdc 100644
--- a/pkgs/by-name/no/nominatim-ui/package.nix
+++ b/pkgs/by-name/no/nominatim-ui/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     teams = with lib.teams; [
       geospatial
-      ngi
     ];
     changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${finalAttrs.version}";
   };
diff --git a/pkgs/by-name/no/nominatim/nominatim-api.nix b/pkgs/by-name/no/nominatim/nominatim-api.nix
index 57fad6142d1b..54cc09190335 100644
--- a/pkgs/by-name/no/nominatim/nominatim-api.nix
+++ b/pkgs/by-name/no/nominatim/nominatim-api.nix
@@ -58,7 +58,6 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ mausch ];
     teams = with lib.teams; [
       geospatial
-      ngi
     ];
   };
 }
diff --git a/pkgs/by-name/no/nominatim/package.nix b/pkgs/by-name/no/nominatim/package.nix
index 2e7149995db8..0c5a90394d2f 100644
--- a/pkgs/by-name/no/nominatim/package.nix
+++ b/pkgs/by-name/no/nominatim/package.nix
@@ -78,7 +78,6 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ mausch ];
     teams = with lib.teams; [
       geospatial
-      ngi
     ];
     mainProgram = "nominatim";
   };
diff --git a/pkgs/by-name/ok/oku/package.nix b/pkgs/by-name/ok/oku/package.nix
index 8b2a87d90e2f..441f04f5bb60 100644
--- a/pkgs/by-name/ok/oku/package.nix
+++ b/pkgs/by-name/ok/oku/package.nix
@@ -67,7 +67,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/OkuBrowser/oku/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "oku";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 77df852fc292..66537010c7a4 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -87,7 +87,6 @@ buildGoModule (finalAttrs: {
     description = "Webpage bookmarking and snapshotting service";
     homepage = "https://github.com/asciimoo/omnom";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.ngi ];
     mainProgram = "omnom";
   };
 })
diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index b94a14af7dc9..39b4ad893878 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -87,7 +87,6 @@ ocamlPackages.buildDunePackage {
       ethancedwards8
       redianthus
     ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "owi";
     badPlatforms = lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index d2343eb3150a..d6936d2e2bff 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -44,7 +44,6 @@ php.buildComposerProject2 (finalAttrs: {
     description = "Federated image sharing platform";
     license = lib.licenses.agpl3Only;
     homepage = "https://pixelfed.org/";
-    teams = with lib.teams; [ ngi ];
     platforms = php.meta.platforms;
   };
 })
diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
index 73ce0ed9eef9..3e07251dca78 100644
--- a/pkgs/by-name/pw/pwdsphinx/package.nix
+++ b/pkgs/by-name/pw/pwdsphinx/package.nix
@@ -67,7 +67,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://www.ctrlc.hu/~stef/blog/posts/sphinx.html";
     downloadPage = "https://github.com/stef/pwdsphinx";
     changelog = "https://github.com/stef/pwdsphinx/releases/tag/v${version}";
-    teams = [ lib.teams.ngi ];
     license = lib.licenses.gpl3Plus;
     mainProgram = "sphinx";
   };
diff --git a/pkgs/by-name/qu/quick-sasl/package.nix b/pkgs/by-name/qu/quick-sasl/package.nix
index 8c778e617d56..a4f1e2f8f526 100644
--- a/pkgs/by-name/qu/quick-sasl/package.nix
+++ b/pkgs/by-name/qu/quick-sasl/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.com/arpa2/Quick-SASL/-/blob/v${finalAttrs.version}/CHANGES";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     mainProgram = "qsasl-server";
   };
diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index a21c8674ab76..f9b19b0390c4 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -82,7 +82,6 @@ lib.checkListOfEnum "${pname}: platform"
         downloadPage = "https://github.com/raysan5/raylib";
         license = lib.licenses.zlib;
         maintainers = [ lib.maintainers.diniamo ];
-        teams = [ lib.teams.ngi ];
         platforms = lib.platforms.all;
         changelog = "https://github.com/raysan5/raylib/blob/${finalAttrs.version}/CHANGELOG";
       };
diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index feef672373c9..3ad0a3b0215d 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -85,6 +85,5 @@ stdenv.mkDerivation {
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.astro ];
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 6302d5ea6b8d..3fc243cf13b2 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -68,7 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     mainProgram = "reaction";
     maintainers = with lib.maintainers; [ ppom ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ro/rosenpass/package.nix b/pkgs/by-name/ro/rosenpass/package.nix
index e0fe37b334f0..03f68194d8f3 100644
--- a/pkgs/by-name/ro/rosenpass/package.nix
+++ b/pkgs/by-name/ro/rosenpass/package.nix
@@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [ wucke13 ];
-    teams = with lib.teams; [ ngi ];
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
diff --git a/pkgs/by-name/sc/scion-bootstrapper/package.nix b/pkgs/by-name/sc/scion-bootstrapper/package.nix
index ab96b3757f3d..273452b971ac 100644
--- a/pkgs/by-name/sc/scion-bootstrapper/package.nix
+++ b/pkgs/by-name/sc/scion-bootstrapper/package.nix
@@ -65,7 +65,6 @@ buildGoModule (finalAttrs: {
       matthewcroughan
       sarcasticadmin
     ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "scion-bootstrapper";
   };
 })
diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index 4b0fd2a7eabb..abc3ca07f073 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -56,6 +56,5 @@ buildGoModule (finalAttrs: {
       sarcasticadmin
       matthewcroughan
     ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index fd6b64e8ea70..3f491a522b78 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -174,7 +174,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       hexa
       supinie
     ];
-    teams = with lib.teams; [ ngi ];
     mainProgram = "servo";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
index e686bb3d6852..05eec29dab46 100644
--- a/pkgs/by-name/sl/slipshow/package.nix
+++ b/pkgs/by-name/sl/slipshow/package.nix
@@ -61,7 +61,6 @@ ocamlPackages.buildDunePackage rec {
     license = lib.licenses.gpl3Only;
     downloadPage = "https://github.com/panglesd/slipshow";
     maintainers = [ lib.maintainers.ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "slipshow";
   };
 }
diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index d092483c5c25..a80c9ea75f50 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -99,7 +99,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = [ ];
-    teams = [ lib.teams.ngi ];
     mainProgram = "sniffnet";
   };
 })
diff --git a/pkgs/by-name/so/sofia_sip/package.nix b/pkgs/by-name/so/sofia_sip/package.nix
index 98b4dc63220a..f5fd451a42d2 100644
--- a/pkgs/by-name/so/sofia_sip/package.nix
+++ b/pkgs/by-name/so/sofia_sip/package.nix
@@ -102,7 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/freeswitch/sofia-sip";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl2Plus;
-    teams = [ lib.teams.ngi ];
     pkgConfigModules = [
       "sofia-sip-ua"
       "sofia-sip-ua-glib"
diff --git a/pkgs/by-name/st/steamworks/package.nix b/pkgs/by-name/st/steamworks/package.nix
index f8c48dffcbb2..9fbb4e2a5bb5 100644
--- a/pkgs/by-name/st/steamworks/package.nix
+++ b/pkgs/by-name/st/steamworks/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.com/arpa2/steamworks/-/blob/v${finalAttrs.version}/CHANGES";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index d7b839c9dba9..49b114e0c814 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -71,6 +71,5 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       ailsa-sun
     ];
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
index 2ff7d56aefc2..fd16db009231 100644
--- a/pkgs/by-name/sy/sylk/package.nix
+++ b/pkgs/by-name/sy/sylk/package.nix
@@ -38,7 +38,6 @@ appimageTools.wrapType2 rec {
     license = lib.licenses.agpl3Plus;
     mainProgram = "sylk";
     maintainers = with lib.maintainers; [ zimbatm ];
-    teams = with lib.teams; [ ngi ];
     platforms = [
       "i386-linux"
       "x86_64-linux"
diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index d2fcb511e53c..bbe529e53971 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -55,7 +55,6 @@ python3Packages.buildPythonApplication rec {
     downloadPage = "https://github.com/AGProjects/sylkserver";
     changelog = "https://github.com/AGProjects/sylkserver/releases/tag/${version}";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
     mainProgram = "sylk-server";
   };
 }
diff --git a/pkgs/by-name/ta/taldir/package.nix b/pkgs/by-name/ta/taldir/package.nix
index d0cbcbf21a0f..200b501a51c8 100644
--- a/pkgs/by-name/ta/taldir/package.nix
+++ b/pkgs/by-name/ta/taldir/package.nix
@@ -42,7 +42,6 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://git.taler.net/taldir.git";
     description = "Directory service to resolve wallet mailboxes by messenger addresses";
-    teams = with lib.teams; [ ngi ];
     # themadbit will maintain after being added to maintainers
     maintainers = [ ];
     license = lib.licenses.agpl3Plus;
diff --git a/pkgs/by-name/ta/taler-challenger/package.nix b/pkgs/by-name/ta/taler-challenger/package.nix
index 288b2c06b36f..cbaea28aef52 100644
--- a/pkgs/by-name/ta/taler-challenger/package.nix
+++ b/pkgs/by-name/ta/taler-challenger/package.nix
@@ -76,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.taler.net/challenger.git";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ta/taler-depolymerization/package.nix b/pkgs/by-name/ta/taler-depolymerization/package.nix
index 91cbbf61c864..6b84310cdd0d 100644
--- a/pkgs/by-name/ta/taler-depolymerization/package.nix
+++ b/pkgs/by-name/ta/taler-depolymerization/package.nix
@@ -37,6 +37,5 @@ rustPlatform.buildRustPackage {
     description = "Wire gateway for Bitcoin/Ethereum";
     homepage = "https://git.taler.net/depolymerization.git/";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
index 185af90a718b..07f4004b1c6a 100644
--- a/pkgs/by-name/ta/taler-exchange/package.nix
+++ b/pkgs/by-name/ta/taler-exchange/package.nix
@@ -128,7 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.taler.net/exchange.git/tree/ChangeLog";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
index d4ff3ccfe297..e79bd1ce5611 100644
--- a/pkgs/by-name/ta/taler-mdb/package.nix
+++ b/pkgs/by-name/ta/taler-mdb/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.taler.net/taler-mdb.git";
     description = "Sales integration with the Multi-Drop-Bus of Snack machines, NFC readers and QR code display";
     license = lib.licenses.agpl3Plus;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
     mainProgram = "taler-mdb";
   };
diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index 90bfac3411bb..e39b86adcb18 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -115,7 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.taler.net/merchant.git/tree/ChangeLog";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ astro ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ta/taler-sync/package.nix b/pkgs/by-name/ta/taler-sync/package.nix
index 43f5fad03afd..543bfe248c4b 100644
--- a/pkgs/by-name/ta/taler-sync/package.nix
+++ b/pkgs/by-name/ta/taler-sync/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.taler.net/sync.git";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
-    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
index 91156eb33cb5..09c47ebc2984 100644
--- a/pkgs/by-name/ta/taler-twister/package.nix
+++ b/pkgs/by-name/ta/taler-twister/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://git.taler.net/twister.git";
     description = "Fault injector for HTTP traffic";
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
     license = lib.licenses.agpl3Plus;
     mainProgram = "twister";
diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 68bcedf8f3c6..20ea643e3b7d 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git.taler.net/wallet-core.git/";
     description = "CLI wallet for GNU Taler written in TypeScript and Anastasis Web UI";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
     platforms = lib.platforms.linux;
     mainProgram = "taler-wallet-cli";
     # ./configure doesn't understand --build / --host
diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index 539f9a503049..c74fbc4496eb 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -48,7 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/teamtype/teamtype/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.agpl3Plus;
     mainProgram = "teamtype";
-    teams = [ lib.teams.ngi ];
     maintainers = with lib.maintainers; [
       prince213
       ethancedwards8
diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
index 7c5404e804c0..1a7b2eea3796 100644
--- a/pkgs/by-name/tl/tlspool/package.nix
+++ b/pkgs/by-name/tl/tlspool/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-40 # docs
       bsd2 # userspace
     ];
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     platforms = lib.platforms.linux;
     mainProgram = "tlsserver";
diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
index 58a3c1ff0112..3e1d3e529e4f 100644
--- a/pkgs/by-name/ts/tslib/package.nix
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -27,6 +27,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.linux; # requires linux headers <linux/input.h>
     maintainers = with lib.maintainers; [ shogo ];
-    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index dc6dadddc3a4..6a42a118c5c3 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -135,7 +135,6 @@ python.pkgs.buildPythonApplication rec {
     ];
     teams = with lib.teams; [
       geospatial
-      ngi
     ];
     mainProgram = "umap";
   };
diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
index 6bebf3fe9c20..4d964dbe2401 100644
--- a/pkgs/by-name/yf/yffi/package.nix
+++ b/pkgs/by-name/yf/yffi/package.nix
@@ -44,7 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     downloadPage = "https://github.com/y-crdt/y-crdt/tags";
     changelog = "https://github.com/y-crdt/y-crdt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     platforms = with lib.platforms; linux;
   };
 })
diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 317e5494f790..645b6faf0183 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -212,7 +212,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/freeswitch/spandsp";
     platforms = with lib.platforms; unix;
     maintainers = with lib.maintainers; [ misuzu ];
-    teams = [ lib.teams.ngi ];
     license = lib.licenses.gpl2;
     downloadPage = "http://www.soft-switch.org/downloads/spandsp/";
   };
diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index 8e74f6ca8574..8049014a39b7 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -60,6 +60,5 @@ buildPythonPackage rec {
     homepage = "https://gitlab.com/coroner/cryptodatahub";
     changelog = "https://gitlab.com/coroner/cryptodatahub/-/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.mpl20;
-    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index 024b42ebbd2b..259a24a5d14d 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -76,6 +76,5 @@ buildPythonPackage rec {
     license = lib.licenses.mpl20;
     mainProgram = "cryptolyze";
     maintainers = with lib.maintainers; [ kranzes ];
-    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index ec940c13da59..f8992bfb8a3b 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -66,6 +66,5 @@ buildPythonPackage rec {
     changelog = "https://gitlab.com/coroner/cryptoparser/-/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ kranzes ];
-    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
index 9d22b2423c2f..cc0080d01c48 100644
--- a/pkgs/development/python-modules/django-cache-memoize/default.nix
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -48,6 +48,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/peterbe/django-cache-memoize";
     changelog = "https://github.com/peterbe/django-cache-memoize/blob/${src.rev}/CHANGELOG.rst";
     license = lib.licenses.mpl20;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
index bbbc9cdd1d86..1a3532ec36bd 100644
--- a/pkgs/development/python-modules/dmt-core/default.nix
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -80,6 +80,5 @@ buildPythonPackage rec {
       jasonodoom
       jleightcap
     ];
-    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/doubleratchet/default.nix b/pkgs/development/python-modules/doubleratchet/default.nix
index 83abc30b3ee1..6f473932b239 100644
--- a/pkgs/development/python-modules/doubleratchet/default.nix
+++ b/pkgs/development/python-modules/doubleratchet/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Syndace/python-doubleratchet";
     changelog = "https://github.com/Syndace/python-doubleratchet/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ axler1 ];
   };
 }
diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index c9b9442bca1c..807f61810d27 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -52,7 +52,6 @@ buildPythonPackage rec {
       homepage
       license
       maintainers
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
index 61c75c41bc80..20904702c20b 100644
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ b/pkgs/development/python-modules/ds-reporting-lib/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
       homepage
       license
       maintainers
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
index 04cf758c3630..70666fef4b3d 100644
--- a/pkgs/development/python-modules/ds-server-lib/default.nix
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -54,7 +54,6 @@ buildPythonPackage rec {
       homepage
       license
       maintainers
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/ds-xbom-lib/default.nix b/pkgs/development/python-modules/ds-xbom-lib/default.nix
index 96aa18f76817..5db9ad3d0d6a 100644
--- a/pkgs/development/python-modules/ds-xbom-lib/default.nix
+++ b/pkgs/development/python-modules/ds-xbom-lib/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
       homepage
       license
       maintainers
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/gdstk/default.nix b/pkgs/development/python-modules/gdstk/default.nix
index 47390eb908c4..ff3849470a2e 100644
--- a/pkgs/development/python-modules/gdstk/default.nix
+++ b/pkgs/development/python-modules/gdstk/default.nix
@@ -87,7 +87,6 @@ buildPythonPackage {
       changelog
       license
       maintainers
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
index e93de00b4c3a..ba3b476e57ff 100644
--- a/pkgs/development/python-modules/highctidh/default.nix
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -41,7 +41,6 @@ buildPythonPackage rec {
     description = "Fork of high-ctidh as as a portable shared library with Python bindings";
     homepage = "https://codeberg.org/vula/highctidh";
     license = lib.licenses.publicDomain;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [
       lorenzleutgeb
       mightyiam
diff --git a/pkgs/development/python-modules/lb-matching-tools/default.nix b/pkgs/development/python-modules/lb-matching-tools/default.nix
index 856a641689ec..5cccda4f879c 100644
--- a/pkgs/development/python-modules/lb-matching-tools/default.nix
+++ b/pkgs/development/python-modules/lb-matching-tools/default.nix
@@ -36,6 +36,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/metabrainz/listenbrainz-matching-tools";
     changelog = "https://github.com/metabrainz/listenbrainz-matching-tools/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/liberty-parser/default.nix b/pkgs/development/python-modules/liberty-parser/default.nix
index fc66f6ebbae0..ff2f08a22aab 100644
--- a/pkgs/development/python-modules/liberty-parser/default.nix
+++ b/pkgs/development/python-modules/liberty-parser/default.nix
@@ -60,6 +60,5 @@ buildPythonPackage rec {
       gpl3Plus
     ];
     maintainers = with lib.maintainers; [ eljamm ];
-    teams = with lib.teams; [ ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/liblistenbrainz/default.nix b/pkgs/development/python-modules/liblistenbrainz/default.nix
index 867fc84fa7d5..ac61f36988df 100644
--- a/pkgs/development/python-modules/liblistenbrainz/default.nix
+++ b/pkgs/development/python-modules/liblistenbrainz/default.nix
@@ -40,6 +40,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/metabrainz/liblistenbrainz";
     changelog = "https://github.com/metabrainz/liblistenbrainz/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/msrplib/default.nix b/pkgs/development/python-modules/msrplib/default.nix
index c6d769382825..229f5555d583 100644
--- a/pkgs/development/python-modules/msrplib/default.nix
+++ b/pkgs/development/python-modules/msrplib/default.nix
@@ -34,8 +34,5 @@ buildPythonPackage {
     description = "MSRP (RFC4975) client library";
     homepage = "https://github.com/AGProjects/python3-msrplib";
     license = lib.licenses.lgpl21Plus;
-    teams = [
-      lib.teams.ngi
-    ];
   };
 }
diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix
index 8f4fa6a957df..17f031f40d39 100644
--- a/pkgs/development/python-modules/omemo/default.nix
+++ b/pkgs/development/python-modules/omemo/default.nix
@@ -74,7 +74,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Syndace/python-omemo";
     changelog = "https://github.com/Syndace/python-omemo/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ themadbit ];
   };
 }
diff --git a/pkgs/development/python-modules/opaque/default.nix b/pkgs/development/python-modules/opaque/default.nix
index 7c9996dcf2e1..6213d75a1282 100644
--- a/pkgs/development/python-modules/opaque/default.nix
+++ b/pkgs/development/python-modules/opaque/default.nix
@@ -47,7 +47,6 @@ buildPythonPackage rec {
       description
       homepage
       license
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/otr/default.nix b/pkgs/development/python-modules/otr/default.nix
index 38e1927c129b..68ddf50fc918 100644
--- a/pkgs/development/python-modules/otr/default.nix
+++ b/pkgs/development/python-modules/otr/default.nix
@@ -42,8 +42,5 @@ buildPythonPackage rec {
     description = "Off-The-Record Messaging protocol implementation for Python";
     homepage = "https://github.com/AGProjects/python3-otr";
     license = lib.licenses.lgpl21Plus;
-    teams = [
-      lib.teams.ngi
-    ];
   };
 }
diff --git a/pkgs/development/python-modules/pluralizer/default.nix b/pkgs/development/python-modules/pluralizer/default.nix
index b798c810ac7e..9971512560ce 100644
--- a/pkgs/development/python-modules/pluralizer/default.nix
+++ b/pkgs/development/python-modules/pluralizer/default.nix
@@ -29,6 +29,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/weixu365/pluralizer-py";
     changelog = "https://github.com/weixu365/pluralizer-py/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
index 421a16a06920..2e010badbfbe 100644
--- a/pkgs/development/python-modules/plyer/default.nix
+++ b/pkgs/development/python-modules/plyer/default.nix
@@ -87,8 +87,5 @@ buildPythonPackage rec {
     description = "Plyer is a platform-independent api to use features commonly found on various platforms";
     homepage = "https://github.com/kivy/plyer";
     license = lib.licenses.mit;
-    teams = [
-      lib.teams.ngi
-    ];
   };
 }
diff --git a/pkgs/development/python-modules/pyequihash/default.nix b/pkgs/development/python-modules/pyequihash/default.nix
index 54b033d2b89e..e47edcec0503 100644
--- a/pkgs/development/python-modules/pyequihash/default.nix
+++ b/pkgs/development/python-modules/pyequihash/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage rec {
       description
       homepage
       license
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
index ca3e61692cee..139cf35e9c76 100644
--- a/pkgs/development/python-modules/pyoprf/default.nix
+++ b/pkgs/development/python-modules/pyoprf/default.nix
@@ -59,7 +59,6 @@ buildPythonPackage rec {
       description
       changelog
       license
-      teams
       ;
   };
 }
diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index 212a90f2bede..70b81f0ce42f 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage rec {
       chanley
       yureien
     ];
-    teams = [ lib.teams.ngi ];
     longDescription = ''
       This package is a collection of modules that are useful when building python applications. Their purpose is to eliminate the need to divert resources into implementing the small tasks that every application needs to do in order to run successfully and focus instead on the application logic itself.
       The modules that the application package provides are:
diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
index 0cb17e89985b..a3f7a24175ef 100644
--- a/pkgs/development/python-modules/python3-sipsimple/default.nix
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -156,7 +156,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://sipsimpleclient.org/";
     downloadPage = "https://github.com/AGProjects/python3-sipsimple";
     license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
     maintainers = [ lib.maintainers.ethancedwards8 ];
   };
 })
diff --git a/pkgs/development/python-modules/requests-http-message-signatures/default.nix b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
index 94662782c827..78dd19fc7b06 100644
--- a/pkgs/development/python-modules/requests-http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
@@ -37,6 +37,5 @@ buildPythonPackage rec {
     homepage = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures";
     changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
index 7ac981cfda2b..bf7b79d5248d 100644
--- a/pkgs/development/python-modules/sat-tmp/default.nix
+++ b/pkgs/development/python-modules/sat-tmp/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage rec {
     homepage = "https://libervia.org";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/troi/default.nix b/pkgs/development/python-modules/troi/default.nix
index 32367c46f539..60684b20b979 100644
--- a/pkgs/development/python-modules/troi/default.nix
+++ b/pkgs/development/python-modules/troi/default.nix
@@ -84,6 +84,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/metabrainz/troi-recommendation-playground";
     changelog = "https://github.com/metabrainz/troi-recommendation-playground/releases/tag/${src.tag}";
     license = lib.licenses.gpl2Only;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/twomemo/default.nix b/pkgs/development/python-modules/twomemo/default.nix
index 4dfbe7e1b9c4..4dec271bfccf 100644
--- a/pkgs/development/python-modules/twomemo/default.nix
+++ b/pkgs/development/python-modules/twomemo/default.nix
@@ -49,7 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Syndace/python-twomemo";
     changelog = "https://github.com/Syndace/python-twomemo/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = with lib.maintainers; [ themadbit ];
   };
 }
diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
index 78441621aa8d..9f8349ca884f 100644
--- a/pkgs/development/python-modules/typesense/default.nix
+++ b/pkgs/development/python-modules/typesense/default.nix
@@ -73,6 +73,5 @@ buildPythonPackage rec {
     description = "Python client for Typesense, an open source and typo tolerant search engine";
     homepage = "https://github.com/typesense/typesense-python";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/urwid-satext/default.nix b/pkgs/development/python-modules/urwid-satext/default.nix
index f3a9f15d13ab..b6f4544cc837 100644
--- a/pkgs/development/python-modules/urwid-satext/default.nix
+++ b/pkgs/development/python-modules/urwid-satext/default.nix
@@ -40,7 +40,6 @@ buildPythonPackage rec {
     homepage = "https://libervia.org";
     changelog = "https://repos.goffi.org/urwid-satext/file/${src.rev}/CHANGELOG";
     license = lib.licenses.lgpl3Plus;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ lib.maintainers.oluchitheanalyst ];
   };
 }
diff --git a/pkgs/development/python-modules/wokkel/default.nix b/pkgs/development/python-modules/wokkel/default.nix
index 567610a1624a..306e071ab1dc 100644
--- a/pkgs/development/python-modules/wokkel/default.nix
+++ b/pkgs/development/python-modules/wokkel/default.nix
@@ -67,6 +67,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/ralphm/wokkel/blob/${version}/NEWS.rst";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
   };
 }
diff --git a/pkgs/development/python-modules/x3dh/default.nix b/pkgs/development/python-modules/x3dh/default.nix
index 009cb14564dd..5970e5b72c97 100644
--- a/pkgs/development/python-modules/x3dh/default.nix
+++ b/pkgs/development/python-modules/x3dh/default.nix
@@ -49,7 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Syndace/python-x3dh";
     changelog = "https://github.com/Syndace/python-x3dh/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/xcaplib/default.nix b/pkgs/development/python-modules/xcaplib/default.nix
index 33f7607b6a3b..a6059056f514 100644
--- a/pkgs/development/python-modules/xcaplib/default.nix
+++ b/pkgs/development/python-modules/xcaplib/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage {
     description = "XCAP (RFC4825) client library";
     homepage = "https://github.com/AGProjects/python3-xcaplib";
     license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.ngi ];
     maintainers = [ lib.maintainers.ethancedwards8 ];
     mainProgram = "xcapclient3";
   };
diff --git a/pkgs/development/python-modules/xeddsa/default.nix b/pkgs/development/python-modules/xeddsa/default.nix
index a1b2185f7e64..8312625054e5 100644
--- a/pkgs/development/python-modules/xeddsa/default.nix
+++ b/pkgs/development/python-modules/xeddsa/default.nix
@@ -46,7 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Syndace/python-xeddsa";
     changelog = "https://github.com/Syndace/python-xeddsa/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    teams = with lib.teams; [ ngi ];
     maintainers = [ ];
   };
 }
