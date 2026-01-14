From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop urandom
Date: Wed, 14 Jan 2026 16:42:33 +0000
Message-ID: <480085.patch.c3b80e5f789e@nixpkgs.nixlore.dev>
In-Reply-To: <480085@nixpkgs.nixlore.dev>
References: <480085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480085/commits/c3b80e5f789ef9ac0262df692eae153a4ccafe9b
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 8 --------
 pkgs/applications/networking/cluster/calico/default.nix | 2 +-
 pkgs/applications/networking/netmaker/default.nix       | 1 -
 pkgs/by-name/aa/aaxtomp3/package.nix                    | 2 +-
 pkgs/by-name/al/allmark/package.nix                     | 1 -
 pkgs/by-name/ar/argocd-vault-plugin/package.nix         | 2 +-
 pkgs/by-name/av/avalanchego/package.nix                 | 1 -
 pkgs/by-name/bo/booster/package.nix                     | 2 +-
 pkgs/by-name/co/coder/package.nix                       | 1 -
 pkgs/by-name/co/coreth/package.nix                      | 2 +-
 pkgs/by-name/cr/crowdsec/package.nix                    | 1 -
 pkgs/by-name/de/deepgit/package.nix                     | 2 +-
 pkgs/by-name/di/dissent/package.nix                     | 1 -
 pkgs/by-name/do/dockstarter/package.nix                 | 2 +-
 pkgs/by-name/em/emoji-picker/package.nix                | 2 +-
 pkgs/by-name/em/emptty/package.nix                      | 2 +-
 pkgs/by-name/gn/gnostic/package.nix                     | 2 +-
 pkgs/by-name/go/gostatic/package.nix                    | 2 +-
 pkgs/by-name/go/gotags/package.nix                      | 2 +-
 pkgs/by-name/go/gotestfmt/package.nix                   | 2 +-
 pkgs/by-name/go/gotrue-supabase/package.nix             | 2 +-
 pkgs/by-name/go/gotrue/package.nix                      | 2 +-
 pkgs/by-name/go/govers/package.nix                      | 1 -
 pkgs/by-name/im/imaginary/package.nix                   | 1 -
 pkgs/by-name/in/inframap/package.nix                    | 2 +-
 pkgs/by-name/iv/ivpn-service/package.nix                | 1 -
 pkgs/by-name/iv/ivpn/package.nix                        | 1 -
 pkgs/by-name/jo/jobber/package.nix                      | 2 +-
 pkgs/by-name/js/json-plot/package.nix                   | 2 +-
 pkgs/by-name/ka/karmor/package.nix                      | 1 -
 pkgs/by-name/ku/kubernetes-code-generator/package.nix   | 2 +-
 pkgs/by-name/li/linx-server/package.nix                 | 2 +-
 pkgs/by-name/mg/mgmt/package.nix                        | 1 -
 pkgs/by-name/ne/nex/package.nix                         | 2 +-
 pkgs/by-name/oh/oh-my-posh/package.nix                  | 1 -
 pkgs/by-name/ol/olaris-server/package.nix               | 2 +-
 pkgs/by-name/os/osv-scanner/package.nix                 | 1 -
 pkgs/by-name/ot/otel-cli/package.nix                    | 1 -
 pkgs/by-name/pd/pdfmm/package.nix                       | 2 +-
 pkgs/by-name/po/popura/package.nix                      | 2 +-
 pkgs/by-name/pu/publii/package.nix                      | 1 -
 pkgs/by-name/ri/rime-cli/package.nix                    | 2 +-
 pkgs/by-name/rk/rke/package.nix                         | 2 +-
 pkgs/by-name/si/signal-desktop-bin/generic.nix          | 1 -
 pkgs/by-name/st/steamtinkerlaunch/package.nix           | 1 -
 pkgs/by-name/to/toolbox/package.nix                     | 2 +-
 pkgs/by-name/vi/vitess/package.nix                      | 2 +-
 pkgs/by-name/wg/wgnord/package.nix                      | 2 +-
 pkgs/by-name/wt/wtwitch/package.nix                     | 2 +-
 pkgs/by-name/zx/zxfer/package.nix                       | 2 +-
 pkgs/development/tools/devbox/default.nix               | 1 -
 51 files changed, 31 insertions(+), 58 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbb68a96f28c..bd79b140e54d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27407,14 +27407,6 @@
     githubId = 619015;
     name = "Svintsov Dmitry";
   };
-  urandom = {
-    email = "colin@urandom.co.uk";
-    matrix = "@urandom0:matrix.org";
-    github = "urandom2";
-    githubId = 2526260;
-    keys = [ { fingerprint = "04A3 A2C6 0042 784A AEA7  D051 0447 A663 F7F3 E236"; } ];
-    name = "Colin Arnott";
-  };
   urbas = {
     email = "matej.urbas@gmail.com";
     github = "urbas";
diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index 8854fa0e1973..e5873ba4b013 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -37,7 +37,7 @@ builtins.mapAttrs
         changelog = "https://github.com/projectcalico/calico/releases/tag/v${version}";
         description = "Cloud native networking and network security";
         license = lib.licenses.asl20;
-        maintainers = with lib.maintainers; [ urandom ];
+        maintainers = [ ];
         platforms = lib.platforms.linux;
         inherit mainProgram;
       };
diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index 24101101ccf0..87e20c57efab 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      urandom
       qjoly
     ];
     mainProgram = "netmaker";
diff --git a/pkgs/by-name/aa/aaxtomp3/package.nix b/pkgs/by-name/aa/aaxtomp3/package.nix
index 90100a80156a..8bbd43a58384 100644
--- a/pkgs/by-name/aa/aaxtomp3/package.nix
+++ b/pkgs/by-name/aa/aaxtomp3/package.nix
@@ -74,6 +74,6 @@ resholve.mkDerivation rec {
     description = "Convert Audible's .aax filetype to MP3, FLAC, M4A, or OPUS";
     homepage = "https://krumpetpirate.github.io/AAXtoMP3";
     license = lib.licenses.wtfpl;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
index 0d6ed32a322b..4c86ba14cc2a 100644
--- a/pkgs/by-name/al/allmark/package.nix
+++ b/pkgs/by-name/al/allmark/package.nix
@@ -36,7 +36,6 @@ buildGoModule rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
-      urandom
     ];
     mainProgram = "allmark";
   };
diff --git a/pkgs/by-name/ar/argocd-vault-plugin/package.nix b/pkgs/by-name/ar/argocd-vault-plugin/package.nix
index 79c6b736e2b4..ea56f93e3f9d 100644
--- a/pkgs/by-name/ar/argocd-vault-plugin/package.nix
+++ b/pkgs/by-name/ar/argocd-vault-plugin/package.nix
@@ -42,6 +42,6 @@ buildGoModule rec {
     description = "Argo CD plugin to retrieve secrets from Secret Management tools and inject them into Kubernetes secrets";
     mainProgram = "argocd-vault-plugin";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 816c699153b8..3e38ddbafae5 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -44,7 +44,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/ava-labs/avalanchego/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      urandom
       qjoly
     ];
     mainProgram = "avalanchego";
diff --git a/pkgs/by-name/bo/booster/package.nix b/pkgs/by-name/bo/booster/package.nix
index 0f4466c931dd..bce9a84c49a2 100644
--- a/pkgs/by-name/bo/booster/package.nix
+++ b/pkgs/by-name/bo/booster/package.nix
@@ -63,7 +63,7 @@ buildGoModule rec {
     description = "Fast and secure initramfs generator";
     homepage = "https://github.com/anatol/booster";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "init";
   };
 }
diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index 1400b1b29cbd..f27e0b8ada55 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -104,7 +104,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       ghuntley
       kylecarbs
-      urandom
     ];
   };
 
diff --git a/pkgs/by-name/co/coreth/package.nix b/pkgs/by-name/co/coreth/package.nix
index dee08d48c295..742ca2c7ca8d 100644
--- a/pkgs/by-name/co/coreth/package.nix
+++ b/pkgs/by-name/co/coreth/package.nix
@@ -40,6 +40,6 @@ buildGoModule rec {
     homepage = "https://github.com/ava-labs/coreth";
     changelog = "https://github.com/ava-labs/coreth/releases/tag/v${version}";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
index b0aed58f0c93..3dbd8cc625a3 100644
--- a/pkgs/by-name/cr/crowdsec/package.nix
+++ b/pkgs/by-name/cr/crowdsec/package.nix
@@ -80,7 +80,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       jk
-      urandom
     ];
   };
 }
diff --git a/pkgs/by-name/de/deepgit/package.nix b/pkgs/by-name/de/deepgit/package.nix
index 4b6ca8b29758..22c0e5d01591 100644
--- a/pkgs/by-name/de/deepgit/package.nix
+++ b/pkgs/by-name/de/deepgit/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.syntevo.com/deepgit";
     changelog = "https://www.syntevo.com/deepgit/changelog.txt";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "deepgit";
   };
diff --git a/pkgs/by-name/di/dissent/package.nix b/pkgs/by-name/di/dissent/package.nix
index 9a8e469dbf4a..54514deaad60 100644
--- a/pkgs/by-name/di/dissent/package.nix
+++ b/pkgs/by-name/di/dissent/package.nix
@@ -68,7 +68,6 @@ buildGoModule rec {
     mainProgram = "dissent";
     maintainers = with lib.maintainers; [
       hmenke
-      urandom
       aleksana
     ];
   };
diff --git a/pkgs/by-name/do/dockstarter/package.nix b/pkgs/by-name/do/dockstarter/package.nix
index cc6a45a82430..19ad0061378d 100644
--- a/pkgs/by-name/do/dockstarter/package.nix
+++ b/pkgs/by-name/do/dockstarter/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     description = "Make it quick and easy to get up and running with Docker";
     homepage = "https://dockstarter.com";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "ds";
   };
 }
diff --git a/pkgs/by-name/em/emoji-picker/package.nix b/pkgs/by-name/em/emoji-picker/package.nix
index 99281162dc14..c61a3a4c9591 100644
--- a/pkgs/by-name/em/emoji-picker/package.nix
+++ b/pkgs/by-name/em/emoji-picker/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
     description = "CLI Emoji Picker";
     homepage = "https://github.com/bcongdon/ep";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "ep";
   };
 }
diff --git a/pkgs/by-name/em/emptty/package.nix b/pkgs/by-name/em/emptty/package.nix
index 496918ef9341..c9002798578f 100644
--- a/pkgs/by-name/em/emptty/package.nix
+++ b/pkgs/by-name/em/emptty/package.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
     description = "Dead simple CLI Display Manager on TTY";
     homepage = "https://github.com/tvrzna/emptty";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     # many undefined functions
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "emptty";
diff --git a/pkgs/by-name/gn/gnostic/package.nix b/pkgs/by-name/gn/gnostic/package.nix
index 407c5dedcbd7..61f9459dffe8 100644
--- a/pkgs/by-name/gn/gnostic/package.nix
+++ b/pkgs/by-name/gn/gnostic/package.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     description = "Compiler for APIs described by the OpenAPI Specification with plugins for code generation and other API support tasks";
     changelog = "https://github.com/google/gnostic/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/gostatic/package.nix b/pkgs/by-name/go/gostatic/package.nix
index 16678ee1a3db..2589d097a1d5 100644
--- a/pkgs/by-name/go/gostatic/package.nix
+++ b/pkgs/by-name/go/gostatic/package.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     description = "Fast static site generator";
     homepage = "https://github.com/piranha/gostatic";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "gostatic";
   };
 }
diff --git a/pkgs/by-name/go/gotags/package.nix b/pkgs/by-name/go/gotags/package.nix
index 3bd5b356adcf..72b28a427345 100644
--- a/pkgs/by-name/go/gotags/package.nix
+++ b/pkgs/by-name/go/gotags/package.nix
@@ -36,6 +36,6 @@ buildGoModule {
     mainProgram = "gotags";
     homepage = "https://github.com/jstemmer/gotags";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/gotestfmt/package.nix b/pkgs/by-name/go/gotestfmt/package.nix
index 11e83c3e8747..02e2b5ea17af 100644
--- a/pkgs/by-name/go/gotestfmt/package.nix
+++ b/pkgs/by-name/go/gotestfmt/package.nix
@@ -22,6 +22,6 @@ buildGoModule rec {
     homepage = "https://github.com/gotesttools/gotestfmt";
     changelog = "https://github.com/GoTestTools/gotestfmt/releases/tag/v${version}";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/gotrue-supabase/package.nix b/pkgs/by-name/go/gotrue-supabase/package.nix
index f0b9daa11a58..5be7b8c2e566 100644
--- a/pkgs/by-name/go/gotrue-supabase/package.nix
+++ b/pkgs/by-name/go/gotrue-supabase/package.nix
@@ -40,6 +40,6 @@ buildGoModule rec {
     mainProgram = "auth";
     changelog = "https://github.com/supabase/auth/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/gotrue/package.nix b/pkgs/by-name/go/gotrue/package.nix
index 0bb38a9203ab..d0b1e8dc176c 100644
--- a/pkgs/by-name/go/gotrue/package.nix
+++ b/pkgs/by-name/go/gotrue/package.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     mainProgram = "gotrue";
     changelog = "https://github.com/netlify/gotrue/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/govers/package.nix b/pkgs/by-name/go/govers/package.nix
index 29a690bbf10a..6bc5fa827b49 100644
--- a/pkgs/by-name/go/govers/package.nix
+++ b/pkgs/by-name/go/govers/package.nix
@@ -32,7 +32,6 @@ buildGoModule {
     mainProgram = "govers";
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
-      urandom
     ];
   };
 }
diff --git a/pkgs/by-name/im/imaginary/package.nix b/pkgs/by-name/im/imaginary/package.nix
index 222899c264d1..d2dbb5fa55c9 100644
--- a/pkgs/by-name/im/imaginary/package.nix
+++ b/pkgs/by-name/im/imaginary/package.nix
@@ -49,7 +49,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dotlambda
-      urandom
     ];
     mainProgram = "imaginary";
   };
diff --git a/pkgs/by-name/in/inframap/package.nix b/pkgs/by-name/in/inframap/package.nix
index 5f29f6d0be40..7095387e9838 100644
--- a/pkgs/by-name/in/inframap/package.nix
+++ b/pkgs/by-name/in/inframap/package.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     homepage = "https://github.com/cycloidio/inframap";
     changelog = "https://github.com/cycloidio/inframap/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 41ded0f05e00..2f675d3cfc88 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -98,7 +98,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      urandom
       blenderfreaky
     ];
     mainProgram = "ivpn-service";
diff --git a/pkgs/by-name/iv/ivpn/package.nix b/pkgs/by-name/iv/ivpn/package.nix
index 76c74c08932a..c52b364f619e 100644
--- a/pkgs/by-name/iv/ivpn/package.nix
+++ b/pkgs/by-name/iv/ivpn/package.nix
@@ -42,7 +42,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      urandom
       blenderfreaky
     ];
     mainProgram = "ivpn";
diff --git a/pkgs/by-name/jo/jobber/package.nix b/pkgs/by-name/jo/jobber/package.nix
index 1f31f86b43f9..a9094d6f0712 100644
--- a/pkgs/by-name/jo/jobber/package.nix
+++ b/pkgs/by-name/jo/jobber/package.nix
@@ -40,7 +40,7 @@ buildGoModule rec {
     changelog = "https://github.com/dshearer/jobber/releases/tag/v${version}";
     description = "Alternative to cron, with sophisticated status-reporting and error-handling";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "jobber";
   };
 }
diff --git a/pkgs/by-name/js/json-plot/package.nix b/pkgs/by-name/js/json-plot/package.nix
index 742238e6adeb..f024d3dab4ad 100644
--- a/pkgs/by-name/js/json-plot/package.nix
+++ b/pkgs/by-name/js/json-plot/package.nix
@@ -34,7 +34,7 @@ buildGoModule rec {
     description = "Dead simple terminal plots from JSON (or CSV) data. Bar charts, line charts, scatter plots, histograms and heatmaps are supported";
     homepage = "https://github.com/sgreben/jp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "jp";
   };
 }
diff --git a/pkgs/by-name/ka/karmor/package.nix b/pkgs/by-name/ka/karmor/package.nix
index 3e63451baed5..ca0572bb2f84 100644
--- a/pkgs/by-name/ka/karmor/package.nix
+++ b/pkgs/by-name/ka/karmor/package.nix
@@ -57,7 +57,6 @@ buildGoModule rec {
     changelog = "https://github.com/kubearmor/kubearmor-client/releases/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      urandom
       kashw2
     ];
   };
diff --git a/pkgs/by-name/ku/kubernetes-code-generator/package.nix b/pkgs/by-name/ku/kubernetes-code-generator/package.nix
index 57eba675f606..32d833bf631d 100644
--- a/pkgs/by-name/ku/kubernetes-code-generator/package.nix
+++ b/pkgs/by-name/ku/kubernetes-code-generator/package.nix
@@ -27,6 +27,6 @@ buildGoModule rec {
     changelog = "https://github.com/kubernetes/code-generator/releases/tag/v${version}";
     description = "Kubernetes code generation";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/linx-server/package.nix b/pkgs/by-name/li/linx-server/package.nix
index e712312b321d..e4fb7eedae43 100644
--- a/pkgs/by-name/li/linx-server/package.nix
+++ b/pkgs/by-name/li/linx-server/package.nix
@@ -29,6 +29,6 @@ buildGoModule {
     description = "Self-hosted file/code/media sharing website";
     homepage = "https://put.icu";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
index 572676277fa0..6d36e9c10654 100644
--- a/pkgs/by-name/mg/mgmt/package.nix
+++ b/pkgs/by-name/mg/mgmt/package.nix
@@ -57,7 +57,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://mgmtconfig.com";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      urandom
       karpfediem
     ];
     mainProgram = "mgmt";
diff --git a/pkgs/by-name/ne/nex/package.nix b/pkgs/by-name/ne/nex/package.nix
index 270449d0c42b..641e2d7eccf0 100644
--- a/pkgs/by-name/ne/nex/package.nix
+++ b/pkgs/by-name/ne/nex/package.nix
@@ -33,6 +33,6 @@ buildGoModule {
     mainProgram = "nex";
     homepage = "https://github.com/blynn/nex";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index f126bf25c82f..6b53349e9ea1 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -53,7 +53,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lucperkins
-      urandom
     ];
   };
 }
diff --git a/pkgs/by-name/ol/olaris-server/package.nix b/pkgs/by-name/ol/olaris-server/package.nix
index 22db2d5a5790..35965871e44c 100644
--- a/pkgs/by-name/ol/olaris-server/package.nix
+++ b/pkgs/by-name/ol/olaris-server/package.nix
@@ -64,6 +64,6 @@ buildGoModule rec {
     homepage = "https://gitlab.com/olaris/olaris-server";
     changelog = "https://gitlab.com/olaris/olaris-server/-/releases/v${version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/os/osv-scanner/package.nix b/pkgs/by-name/os/osv-scanner/package.nix
index 659a6acf5e71..ca104d0f6be0 100644
--- a/pkgs/by-name/os/osv-scanner/package.nix
+++ b/pkgs/by-name/os/osv-scanner/package.nix
@@ -46,7 +46,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       stehessel
-      urandom
     ];
   };
 }
diff --git a/pkgs/by-name/ot/otel-cli/package.nix b/pkgs/by-name/ot/otel-cli/package.nix
index 2ea4677640ac..dcf618eec5a7 100644
--- a/pkgs/by-name/ot/otel-cli/package.nix
+++ b/pkgs/by-name/ot/otel-cli/package.nix
@@ -45,7 +45,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       emattiza
-      urandom
     ];
     mainProgram = "otel-cli";
   };
diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index eaffafe2fa00..133a376b8762 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -53,7 +53,7 @@ resholve.mkDerivation {
     description = "Graphical assistant to reduce the size of a PDF file";
     homepage = "https://github.com/jpfleury/pdfmm";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "pdfmm";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/po/popura/package.nix b/pkgs/by-name/po/popura/package.nix
index 935d9351f6d2..8a16a6244949 100644
--- a/pkgs/by-name/po/popura/package.nix
+++ b/pkgs/by-name/po/popura/package.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
     description = "Alternative Yggdrasil network client";
     homepage = "https://github.com/popura-network/popura";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "yggdrasil";
   };
 }
diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 183bfe79102d..fd00f5e4c14c 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/getpublii/publii/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      urandom
       sebtm
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/ri/rime-cli/package.nix b/pkgs/by-name/ri/rime-cli/package.nix
index 649acfa26bc7..62c8f83037a5 100644
--- a/pkgs/by-name/ri/rime-cli/package.nix
+++ b/pkgs/by-name/ri/rime-cli/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
     changelog = "https://github.com/puddinging/rime-cli/releases/tag/v${version}";
     description = "Command line tool to add customized vocabulary for Rime IME";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "rime-cli";
   };
 }
diff --git a/pkgs/by-name/rk/rke/package.nix b/pkgs/by-name/rk/rke/package.nix
index 0cc3942b1cf2..7d29ef06801a 100644
--- a/pkgs/by-name/rk/rke/package.nix
+++ b/pkgs/by-name/rk/rke/package.nix
@@ -31,6 +31,6 @@ buildGoModule rec {
     mainProgram = "rke";
     changelog = "https://github.com/rancher/rke/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 98b6d389f467..12fe5dfde635 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -298,7 +298,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       mic92
       equirosa
-      urandom
       bkchr
       emily
       Gliczy
diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index edaf53e99a1e..74defb2222a0 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -112,7 +112,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/sonic2kk/steamtinkerlaunch";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
-      urandom
       surfaceflinger
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index 36a28569ed89..be2ed1c65f3c 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -56,7 +56,7 @@ buildGoModule rec {
     changelog = "https://github.com/containers/toolbox/releases/tag/${version}";
     description = "Tool for containerized command line environments on Linux";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "toolbox";
   };
 }
diff --git a/pkgs/by-name/vi/vitess/package.nix b/pkgs/by-name/vi/vitess/package.nix
index dcd11d6d1225..3cc334edfde9 100644
--- a/pkgs/by-name/vi/vitess/package.nix
+++ b/pkgs/by-name/vi/vitess/package.nix
@@ -30,6 +30,6 @@ buildGoModule rec {
     changelog = "https://github.com/vitessio/vitess/releases/tag/v${version}";
     description = "Database clustering system for horizontal scaling of MySQL";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/wg/wgnord/package.nix b/pkgs/by-name/wg/wgnord/package.nix
index 87bb9c2c984c..8cfada43b3e5 100644
--- a/pkgs/by-name/wg/wgnord/package.nix
+++ b/pkgs/by-name/wg/wgnord/package.nix
@@ -60,7 +60,7 @@ resholve.mkDerivation rec {
     description = "NordVPN Wireguard (NordLynx) client in POSIX shell";
     homepage = "https://github.com/phirecc/wgnord";
     changelog = "https://github.com/phirecc/wgnord/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "wgnord";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index 569f32735d2d..2de0d03a473f 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -88,7 +88,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Terminal user interface for Twitch";
     homepage = "https://github.com/krathalan/wtwitch";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.urandom ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "wtwitch";
   };
diff --git a/pkgs/by-name/zx/zxfer/package.nix b/pkgs/by-name/zx/zxfer/package.nix
index 621e4455df13..5de94bd3f1c7 100644
--- a/pkgs/by-name/zx/zxfer/package.nix
+++ b/pkgs/by-name/zx/zxfer/package.nix
@@ -82,7 +82,7 @@ resholve.mkDerivation rec {
     homepage = "https://github.com/allanjude/zxfer";
     changelog = "https://github.com/allanjude/zxfer/releases/tag/v${version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "zxfer";
   };
 }
diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index bd844c1b73af..b933646dcb14 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -43,7 +43,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.jetify.com/devbox";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      urandom
       lagoja
       madeddie
     ];
