From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop offline
Date: Sun, 25 Jan 2026 01:16:16 +0000
Message-ID: <483520.patch.e9cfcb3b5d9f@nixpkgs.nixlore.dev>
In-Reply-To: <483520@nixpkgs.nixlore.dev>
References: <483520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483520/commits/e9cfcb3b5d9f5a7a9adca632c602b16fde42eb83
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/github-teams.json                            | 1 -
 maintainers/maintainer-list.nix                          | 6 ------
 nixos/tests/cadvisor.nix                                 | 1 -
 nixos/tests/docker.nix                                   | 5 -----
 nixos/tests/elk.nix                                      | 1 -
 nixos/tests/flannel.nix                                  | 2 --
 nixos/tests/influxdb.nix                                 | 3 ---
 nixos/tests/influxdb2.nix                                | 3 ---
 nixos/tests/mongodb.nix                                  | 1 -
 nixos/tests/peerflix.nix                                 | 3 ---
 nixos/tests/rabbitmq.nix                                 | 3 ---
 pkgs/applications/networking/cluster/cni/default.nix     | 1 -
 pkgs/applications/networking/cluster/kops/default.nix    | 1 -
 pkgs/applications/networking/cluster/spark/default.nix   | 1 -
 pkgs/applications/networking/znc/modules.nix             | 6 ++----
 pkgs/applications/virtualization/docker/default.nix      | 1 -
 pkgs/applications/virtualization/docker/gc.nix           | 2 +-
 pkgs/build-support/docker/nix-prefetch-docker.nix        | 2 +-
 pkgs/by-name/ap/apktool/package.nix                      | 2 +-
 pkgs/by-name/au/augeas/package.nix                       | 2 +-
 pkgs/by-name/bo/bosun/package.nix                        | 2 +-
 pkgs/by-name/br/brig/package.nix                         | 2 +-
 pkgs/by-name/ca/cadvisor/package.nix                     | 2 +-
 pkgs/by-name/ca/cava/package.nix                         | 1 -
 pkgs/by-name/cg/cgminer/package.nix                      | 1 -
 pkgs/by-name/cl/cloud-hypervisor/package.nix             | 1 -
 pkgs/by-name/co/code-server/package.nix                  | 1 -
 pkgs/by-name/co/containerd/package.nix                   | 1 -
 pkgs/by-name/dr/driftnet/package.nix                     | 2 +-
 pkgs/by-name/ea/easyrsa/package.nix                      | 5 ++---
 pkgs/by-name/fa/fakechroot/package.nix                   | 2 +-
 pkgs/by-name/gi/gitflow/package.nix                      | 2 +-
 pkgs/by-name/go/go-md2man/package.nix                    | 2 +-
 pkgs/by-name/go/go-migrate/package.nix                   | 2 +-
 pkgs/by-name/go/gocryptfs/package.nix                    | 1 -
 pkgs/by-name/go/gore/package.nix                         | 2 +-
 pkgs/by-name/gt/gtk-vnc/package.nix                      | 1 -
 pkgs/by-name/hi/hivex/package.nix                        | 2 +-
 pkgs/by-name/ht/htmlunit-driver/package.nix              | 1 -
 pkgs/by-name/jo/john/package.nix                         | 1 -
 pkgs/by-name/k6/k6/package.nix                           | 1 -
 pkgs/by-name/ka/kail/package.nix                         | 1 -
 pkgs/by-name/ka/kapacitor/package.nix                    | 1 -
 pkgs/by-name/ki/kind/package.nix                         | 1 -
 pkgs/by-name/li/libguestfs/package.nix                   | 1 -
 pkgs/by-name/li/libnfc/package.nix                       | 2 +-
 pkgs/by-name/li/libsass/package.nix                      | 1 -
 pkgs/by-name/li/limesurvey/package.nix                   | 2 +-
 pkgs/by-name/lo/logkeys/package.nix                      | 1 -
 pkgs/by-name/mf/mfcuk/package.nix                        | 2 +-
 pkgs/by-name/mf/mfoc/package.nix                         | 2 +-
 pkgs/by-name/mo/modsecurity_standalone/package.nix       | 2 +-
 pkgs/by-name/ne/neo4j/package.nix                        | 2 +-
 pkgs/by-name/nu/numix-cursor-theme/package.nix           | 2 +-
 pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix    | 2 +-
 pkgs/by-name/ny/nyx/package.nix                          | 2 +-
 pkgs/by-name/op/openshift/package.nix                    | 1 -
 pkgs/by-name/pa/pachyderm/package.nix                    | 2 +-
 pkgs/by-name/re/redis-dump/package.nix                   | 1 -
 pkgs/by-name/ro/rootlesskit/package.nix                  | 2 +-
 pkgs/by-name/ru/runc/package.nix                         | 2 +-
 pkgs/by-name/sa/sauce-connect/package.nix                | 2 +-
 pkgs/by-name/se/selendroid/package.nix                   | 2 +-
 pkgs/by-name/se/selenium-server-standalone/package.nix   | 1 -
 pkgs/by-name/se/seyren/package.nix                       | 2 +-
 pkgs/by-name/su/super-productivity/package.nix           | 1 -
 pkgs/by-name/t/t/package.nix                             | 1 -
 pkgs/by-name/th/thc-hydra/package.nix                    | 2 +-
 pkgs/by-name/us/usbredir/package.nix                     | 2 +-
 pkgs/by-name/va/vault-bin/package.nix                    | 1 -
 pkgs/by-name/va/vault/package.nix                        | 1 -
 pkgs/by-name/wa/wagyu/package.nix                        | 2 +-
 pkgs/by-name/xc/xca/package.nix                          | 1 -
 pkgs/by-name/xp/xpra/package.nix                         | 1 -
 pkgs/by-name/xs/xss-lock/package.nix                     | 1 -
 pkgs/by-name/xs/xsuspender/package.nix                   | 2 +-
 pkgs/by-name/ya/yarn/package.nix                         | 1 -
 pkgs/development/python-modules/carbon/default.nix       | 1 -
 pkgs/development/python-modules/graphite-web/default.nix | 1 -
 pkgs/development/python-modules/pelican/default.nix      | 1 -
 pkgs/development/python-modules/rdbtools/default.nix     | 2 +-
 pkgs/development/python-modules/remarshal/default.nix    | 2 +-
 pkgs/development/python-modules/whisper/default.nix      | 1 -
 pkgs/development/tools/compass/default.nix               | 1 -
 pkgs/servers/monitoring/grafana/default.nix              | 1 -
 pkgs/servers/monitoring/prometheus/jmx-httpserver.nix    | 2 +-
 pkgs/servers/nosql/influxdb/default.nix                  | 1 -
 pkgs/servers/nosql/mongodb/mongodb.nix                   | 4 +---
 pkgs/servers/search/elasticsearch/plugins.nix            | 2 +-
 pkgs/tools/misc/fluentd/default.nix                      | 1 -
 pkgs/tools/misc/logstash/7.x.nix                         | 1 -
 pkgs/tools/networking/flannel/default.nix                | 1 -
 pkgs/tools/networking/openvpn/openvpn_learnaddress.nix   | 2 +-
 pkgs/tools/networking/telepresence/default.nix           | 2 +-
 94 files changed, 44 insertions(+), 119 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 4b8c7efb8566..7600899c8c84 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -508,7 +508,6 @@
     "id": 5536808,
     "maintainers": {
       "johanot": 998763,
-      "offlinehacker": 585547,
       "saschagrunert": 695473,
       "srhb": 219362
     },
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c4f2c636e3e..c66180c9329f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19706,12 +19706,6 @@
     githubId = 9677399;
     name = "Ofek Lev";
   };
-  offline = {
-    email = "jaka@x-truder.net";
-    github = "offlinehacker";
-    githubId = 585547;
-    name = "Jaka Hudoklin";
-  };
   offsetcyan = {
     github = "offsetcyan";
     githubId = 49906709;
diff --git a/nixos/tests/cadvisor.nix b/nixos/tests/cadvisor.nix
index f63f900362d5..6f80d78f4f44 100644
--- a/nixos/tests/cadvisor.nix
+++ b/nixos/tests/cadvisor.nix
@@ -1,7 +1,6 @@
 { lib, ... }:
 {
   name = "cadvisor";
-  meta.maintainers = with lib.maintainers; [ offline ];
 
   nodes = {
     machine = {
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 4279e190a213..7d6b3c400f36 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -2,11 +2,6 @@
 { pkgs, ... }:
 {
   name = "docker";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      offline
-    ];
-  };
 
   nodes = {
     docker =
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index 48e505f24c7c..d10eb1192c89 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -19,7 +19,6 @@ let
       inherit name;
       meta = with pkgs.lib.maintainers; {
         maintainers = [
-          offline
           basvandijk
         ];
       };
diff --git a/nixos/tests/flannel.nix b/nixos/tests/flannel.nix
index 9bcd920bdc70..3dd6962491aa 100644
--- a/nixos/tests/flannel.nix
+++ b/nixos/tests/flannel.nix
@@ -2,8 +2,6 @@
 {
   name = "flannel";
 
-  meta.maintainers = with lib.maintainers; [ offline ];
-
   nodes =
     let
       flannelConfig = {
diff --git a/nixos/tests/influxdb.nix b/nixos/tests/influxdb.nix
index f8ec355469f7..c66792ab76e4 100644
--- a/nixos/tests/influxdb.nix
+++ b/nixos/tests/influxdb.nix
@@ -3,9 +3,6 @@
 { pkgs, ... }:
 {
   name = "influxdb";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
 
   nodes = {
     one =
diff --git a/nixos/tests/influxdb2.nix b/nixos/tests/influxdb2.nix
index f054039fa9a3..cc9539c5120e 100644
--- a/nixos/tests/influxdb2.nix
+++ b/nixos/tests/influxdb2.nix
@@ -1,9 +1,6 @@
 { pkgs, ... }:
 {
   name = "influxdb2";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
 
   nodes.machine =
     { lib, ... }:
diff --git a/nixos/tests/mongodb.nix b/nixos/tests/mongodb.nix
index e0174d4dd345..863c2941a840 100644
--- a/nixos/tests/mongodb.nix
+++ b/nixos/tests/mongodb.nix
@@ -12,7 +12,6 @@ in
 {
   name = "mongodb";
   meta.maintainers = with pkgs.lib.maintainers; [
-    offline
     phile314
     niklaskorz
   ];
diff --git a/nixos/tests/peerflix.nix b/nixos/tests/peerflix.nix
index 92a03157f568..c71727e11f08 100644
--- a/nixos/tests/peerflix.nix
+++ b/nixos/tests/peerflix.nix
@@ -3,9 +3,6 @@
 { pkgs, ... }:
 {
   name = "peerflix";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
 
   nodes = {
     peerflix =
diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
index ab339b95d2ab..68d3e09d0845 100644
--- a/nixos/tests/rabbitmq.nix
+++ b/nixos/tests/rabbitmq.nix
@@ -8,9 +8,6 @@ let
 in
 {
   name = "rabbitmq";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ offline ];
-  };
 
   nodes.machine = {
     services.rabbitmq = {
diff --git a/pkgs/applications/networking/cluster/cni/default.nix b/pkgs/applications/networking/cluster/cni/default.nix
index 95f66bed73dd..1911198b9802 100644
--- a/pkgs/applications/networking/cluster/cni/default.nix
+++ b/pkgs/applications/networking/cluster/cni/default.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     homepage = "https://github.com/containernetworking/cni";
     maintainers = with lib.maintainers; [
-      offline
       vdemeester
     ];
     platforms = [
diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index b6c565a9ee45..2e08c978fd39 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -60,7 +60,6 @@ let
         changelog = "https://github.com/kubernetes/kops/tree/master/docs/releases";
         license = lib.licenses.asl20;
         maintainers = with lib.maintainers; [
-          offline
           zimbatm
           yurrriq
         ];
diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
index 90792ef3dd29..3b1e20abb868 100644
--- a/pkgs/applications/networking/cluster/spark/default.nix
+++ b/pkgs/applications/networking/cluster/spark/default.nix
@@ -89,7 +89,6 @@ let
         platforms = lib.platforms.all;
         maintainers = with lib.maintainers; [
           thoughtpolice
-          offline
           kamilchm
           illustris
         ];
diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 955594eeaf0d..627b1f96ae5e 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -137,7 +137,7 @@ in
     meta = {
       description = "ZNC FiSH module";
       homepage = "https://github.com/oilslump/znc-fish";
-      maintainers = [ lib.maintainers.offline ];
+      maintainers = [ ];
     };
   };
 
@@ -234,9 +234,7 @@ in
       description = "Push notification service module for ZNC";
       homepage = "https://github.com/jreese/znc-push";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        offline
-      ];
+      maintainers = [ ];
     };
   };
 }
diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 935e5ab09084..36106475cc2b 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -67,7 +67,6 @@ let
       docker-meta = {
         license = lib.licenses.asl20;
         maintainers = with lib.maintainers; [
-          offline
           vdemeester
           teutat3s
         ];
diff --git a/pkgs/applications/virtualization/docker/gc.nix b/pkgs/applications/virtualization/docker/gc.nix
index 3f75c0318e76..f6c7e9030a14 100644
--- a/pkgs/applications/virtualization/docker/gc.nix
+++ b/pkgs/applications/virtualization/docker/gc.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     mainProgram = "docker-gc";
     license = lib.licenses.asl20;
     homepage = "https://github.com/spotify/docker-gc";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = docker.meta.platforms;
   };
 }
diff --git a/pkgs/build-support/docker/nix-prefetch-docker.nix b/pkgs/build-support/docker/nix-prefetch-docker.nix
index 1a893e47e0f6..1199fabccefa 100644
--- a/pkgs/build-support/docker/nix-prefetch-docker.nix
+++ b/pkgs/build-support/docker/nix-prefetch-docker.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Script used to obtain source hashes for dockerTools.pullImage";
     mainProgram = "nix-prefetch-docker";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
index d5a8db44706e..3132e200e007 100644
--- a/pkgs/by-name/ap/apktool/package.nix
+++ b/pkgs/by-name/ap/apktool/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/iBotPeaches/Apktool/releases/tag/v${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 })
diff --git a/pkgs/by-name/au/augeas/package.nix b/pkgs/by-name/au/augeas/package.nix
index ab8d027664df..57c960087ed4 100644
--- a/pkgs/by-name/au/augeas/package.nix
+++ b/pkgs/by-name/au/augeas/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://augeas.net/";
     changelog = "https://github.com/hercules-team/augeas/releases/tag/release-${finalAttrs.version}";
     mainProgram = "augtool";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/bo/bosun/package.nix b/pkgs/by-name/bo/bosun/package.nix
index 5732891a9489..ce585bf9647f 100644
--- a/pkgs/by-name/bo/bosun/package.nix
+++ b/pkgs/by-name/bo/bosun/package.nix
@@ -32,7 +32,7 @@ buildGoModule {
     description = "Time Series Alerting Framework";
     license = lib.licenses.mit;
     homepage = "https://bosun.org";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/br/brig/package.nix b/pkgs/by-name/br/brig/package.nix
index 25717a15363f..ae10fcbde46a 100644
--- a/pkgs/by-name/br/brig/package.nix
+++ b/pkgs/by-name/br/brig/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://brig.readthedocs.io";
     changelog = "https://github.com/sahib/brig/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     mainProgram = "brig";
   };
 })
diff --git a/pkgs/by-name/ca/cadvisor/package.nix b/pkgs/by-name/ca/cadvisor/package.nix
index 7a623ffbaf97..0ed14517d55b 100644
--- a/pkgs/by-name/ca/cadvisor/package.nix
+++ b/pkgs/by-name/ca/cadvisor/package.nix
@@ -38,7 +38,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "cadvisor";
     homepage = "https://github.com/google/cadvisor";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ca/cava/package.nix b/pkgs/by-name/ca/cava/package.nix
index 51cc64eced1f..40359a8fb612 100644
--- a/pkgs/by-name/ca/cava/package.nix
+++ b/pkgs/by-name/ca/cava/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/karlstav/cava";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      offline
       mirrexagon
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/cg/cgminer/package.nix b/pkgs/by-name/cg/cgminer/package.nix
index a82f222a7e8b..19d1e5f0cab3 100644
--- a/pkgs/by-name/cg/cgminer/package.nix
+++ b/pkgs/by-name/cg/cgminer/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ckolivas/cgminer";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
-      offline
       mmahut
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 8a40f5ce020a..3919947697fe 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -55,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "cloud-hypervisor";
     maintainers = with lib.maintainers; [
-      offline
       qyliss
       phip1611
     ];
diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
index eefc92499d8e..143af0cc6731 100644
--- a/pkgs/by-name/co/code-server/package.nix
+++ b/pkgs/by-name/co/code-server/package.nix
@@ -327,7 +327,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/coder/code-server";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      offline
       henkery
       code-asher
     ];
diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index e22675804685..cbc5bdfe5c3d 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -103,7 +103,6 @@ buildGoModule rec {
     changelog = "https://github.com/containerd/containerd/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       vdemeester
       getchoo
     ];
diff --git a/pkgs/by-name/dr/driftnet/package.nix b/pkgs/by-name/dr/driftnet/package.nix
index e98af044791a..61f71a70081b 100644
--- a/pkgs/by-name/dr/driftnet/package.nix
+++ b/pkgs/by-name/dr/driftnet/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/deiv/driftnet";
     changelog = "https://github.com/deiv/driftnet/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "driftnet";
   };
diff --git a/pkgs/by-name/ea/easyrsa/package.nix b/pkgs/by-name/ea/easyrsa/package.nix
index 2c88029a56ff..5ca591caf836 100644
--- a/pkgs/by-name/ea/easyrsa/package.nix
+++ b/pkgs/by-name/ea/easyrsa/package.nix
@@ -63,9 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple shell based CA utility";
     homepage = "https://openvpn.net/";
     license = lib.licenses.gpl2Only;
-    maintainers = [
-      lib.maintainers.offline
-      lib.maintainers.numinit
+    maintainers = with lib.maintainers; [
+      numinit
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/fa/fakechroot/package.nix b/pkgs/by-name/fa/fakechroot/package.nix
index 9cca417b8644..c3a625c905ae 100644
--- a/pkgs/by-name/fa/fakechroot/package.nix
+++ b/pkgs/by-name/fa/fakechroot/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/dex4er/fakechroot";
     description = "Give a fake chroot environment through LD_PRELOAD";
     license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 
diff --git a/pkgs/by-name/gi/gitflow/package.nix b/pkgs/by-name/gi/gitflow/package.nix
index e534d74980b3..b2ebf7e011af 100644
--- a/pkgs/by-name/gi/gitflow/package.nix
+++ b/pkgs/by-name/gi/gitflow/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/go/go-md2man/package.nix b/pkgs/by-name/go/go-md2man/package.nix
index ff070f7b950f..9ec627f7cf10 100644
--- a/pkgs/by-name/go/go-md2man/package.nix
+++ b/pkgs/by-name/go/go-md2man/package.nix
@@ -22,6 +22,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "go-md2man";
     license = lib.licenses.mit;
     homepage = "https://github.com/cpuguy83/go-md2man";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/go/go-migrate/package.nix b/pkgs/by-name/go/go-migrate/package.nix
index 3cdd915b9775..8ca5bde0e065 100644
--- a/pkgs/by-name/go/go-migrate/package.nix
+++ b/pkgs/by-name/go/go-migrate/package.nix
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   meta = {
     homepage = "https://github.com/golang-migrate/migrate";
     description = "Database migrations. CLI and Golang library";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "migrate";
   };
diff --git a/pkgs/by-name/go/gocryptfs/package.nix b/pkgs/by-name/go/gocryptfs/package.nix
index f903e11cd906..bb1d70ff710f 100644
--- a/pkgs/by-name/go/gocryptfs/package.nix
+++ b/pkgs/by-name/go/gocryptfs/package.nix
@@ -69,7 +69,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://nuetzlich.net/gocryptfs/";
     maintainers = with lib.maintainers; [
       flokli
-      offline
       prusnak
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/go/gore/package.nix b/pkgs/by-name/go/gore/package.nix
index a617d67ebe80..a15a0c10bfa6 100644
--- a/pkgs/by-name/go/gore/package.nix
+++ b/pkgs/by-name/go/gore/package.nix
@@ -24,6 +24,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "gore";
     homepage = "https://github.com/motemen/gore";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gt/gtk-vnc/package.nix b/pkgs/by-name/gt/gtk-vnc/package.nix
index aa18f6f35bad..0a034375c1f8 100644
--- a/pkgs/by-name/gt/gtk-vnc/package.nix
+++ b/pkgs/by-name/gt/gtk-vnc/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
       raskin
-      offline
     ];
     platforms = lib.platforms.unix;
     mainProgram = "gvnccapture";
diff --git a/pkgs/by-name/hi/hivex/package.nix b/pkgs/by-name/hi/hivex/package.nix
index 17e4d9cf9198..9fde1623738c 100644
--- a/pkgs/by-name/hi/hivex/package.nix
+++ b/pkgs/by-name/hi/hivex/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     description = "Windows registry hive extraction library";
     license = lib.licenses.lgpl2Only;
     homepage = "https://github.com/libguestfs/hivex";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ht/htmlunit-driver/package.nix b/pkgs/by-name/ht/htmlunit-driver/package.nix
index 6ad9d9b3ef3b..97e3e98a23da 100644
--- a/pkgs/by-name/ht/htmlunit-driver/package.nix
+++ b/pkgs/by-name/ht/htmlunit-driver/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     description = "WebDriver server for running Selenium tests on the HtmlUnit headless browser";
     maintainers = with lib.maintainers; [
       coconnor
-      offline
     ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index e1cbaef70ce0..3e6702862af4 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -141,7 +141,6 @@ stdenv.mkDerivation {
     ++ lib.optionals enableUnfree [ lib.licenses.unfreeRedistributable ];
     homepage = "https://github.com/openwall/john/";
     maintainers = with lib.maintainers; [
-      offline
       cherrykitten
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/k6/k6/package.nix b/pkgs/by-name/k6/k6/package.nix
index 3d00b82ed088..ae9d0c12eace 100644
--- a/pkgs/by-name/k6/k6/package.nix
+++ b/pkgs/by-name/k6/k6/package.nix
@@ -42,7 +42,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/grafana/k6/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
-      offline
       kashw2
     ];
   };
diff --git a/pkgs/by-name/ka/kail/package.nix b/pkgs/by-name/ka/kail/package.nix
index e1a92394798f..57aabf030fe2 100644
--- a/pkgs/by-name/ka/kail/package.nix
+++ b/pkgs/by-name/ka/kail/package.nix
@@ -28,7 +28,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/boz/kail";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      offline
       vdemeester
     ];
     mainProgram = "kail";
diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
index 55bba282a623..0a0530dbd4df 100644
--- a/pkgs/by-name/ka/kapacitor/package.nix
+++ b/pkgs/by-name/ka/kapacitor/package.nix
@@ -121,7 +121,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     changelog = "https://github.com/influxdata/kapacitor/blob/master/CHANGELOG.md";
     maintainers = with lib.maintainers; [
-      offline
       totoroot
     ];
   };
diff --git a/pkgs/by-name/ki/kind/package.nix b/pkgs/by-name/ki/kind/package.nix
index 375d78d65976..5a5d0303a46e 100644
--- a/pkgs/by-name/ki/kind/package.nix
+++ b/pkgs/by-name/ki/kind/package.nix
@@ -56,7 +56,6 @@ buildGoModule (finalAttrs: {
     description = "Kubernetes IN Docker - local clusters for testing Kubernetes";
     homepage = "https://github.com/kubernetes-sigs/kind";
     maintainers = with lib.maintainers; [
-      offline
       rawkode
     ];
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index de1c64979b86..3639c982d35f 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -190,7 +190,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://libguestfs.org/";
     changelog = "https://libguestfs.org/guestfs-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
     maintainers = with lib.maintainers; [
-      offline
       lukts30
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/li/libnfc/package.nix b/pkgs/by-name/li/libnfc/package.nix
index 087bb6ed31d3..34b897f332c6 100644
--- a/pkgs/by-name/li/libnfc/package.nix
+++ b/pkgs/by-name/li/libnfc/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for Near Field Communication (NFC)";
     homepage = "https://github.com/nfc-tools/libnfc";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libsass/package.nix b/pkgs/by-name/li/libsass/package.nix
index fab490c41d26..440c7d00463f 100644
--- a/pkgs/by-name/li/libsass/package.nix
+++ b/pkgs/by-name/li/libsass/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       codyopel
-      offline
     ];
     pkgConfigModules = [ "libsass" ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index 238e78b67dc3..2949020b38e0 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     description = "Open source survey application";
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.limesurvey.org";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/lo/logkeys/package.nix b/pkgs/by-name/lo/logkeys/package.nix
index b332c646d320..857cc37a33ef 100644
--- a/pkgs/by-name/lo/logkeys/package.nix
+++ b/pkgs/by-name/lo/logkeys/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/kernc/logkeys";
     maintainers = with lib.maintainers; [
       mikoim
-      offline
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/mf/mfcuk/package.nix b/pkgs/by-name/mf/mfcuk/package.nix
index 676d32e7bcb7..5dd73324610e 100644
--- a/pkgs/by-name/mf/mfcuk/package.nix
+++ b/pkgs/by-name/mf/mfcuk/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     mainProgram = "mfcuk";
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/nfc-tools/mfcuk";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/mf/mfoc/package.nix b/pkgs/by-name/mf/mfoc/package.nix
index 02e286a95a81..2b6a4a61bd6d 100644
--- a/pkgs/by-name/mf/mfoc/package.nix
+++ b/pkgs/by-name/mf/mfoc/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mfoc";
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/nfc-tools/mfoc";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index 58f6d6bbe899..f880488b6268 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source, cross-platform web application firewall (WAF)";
     license = lib.licenses.asl20;
     homepage = "https://github.com/owasp-modsecurity/ModSecurity";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 0c48d301834a..40d095018850 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Highly scalable, robust (fully ACID) native graph database";
     homepage = "https://neo4j.com/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/nu/numix-cursor-theme/package.nix b/pkgs/by-name/nu/numix-cursor-theme/package.nix
index e9a3bf1a11dd..9da7482f0845 100644
--- a/pkgs/by-name/nu/numix-cursor-theme/package.nix
+++ b/pkgs/by-name/nu/numix-cursor-theme/package.nix
@@ -37,6 +37,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://numixproject.github.io";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
index 5caded156795..a079493a602f 100644
--- a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
+++ b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/Ferdi265/numix-solarized-gtk-theme/releases";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.offline ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ny/nyx/package.nix b/pkgs/by-name/ny/nyx/package.nix
index f64f4f173cf7..5620551e560b 100644
--- a/pkgs/by-name/ny/nyx/package.nix
+++ b/pkgs/by-name/ny/nyx/package.nix
@@ -28,6 +28,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "nyx";
     homepage = "https://nyx.torproject.org/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/op/openshift/package.nix b/pkgs/by-name/op/openshift/package.nix
index ff4a9677fd3f..ec71cef12a5e 100644
--- a/pkgs/by-name/op/openshift/package.nix
+++ b/pkgs/by-name/op/openshift/package.nix
@@ -66,7 +66,6 @@ buildGoModule (finalAttrs: {
     homepage = "http://www.openshift.org";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       moretea
       stehessel
     ];
diff --git a/pkgs/by-name/pa/pachyderm/package.nix b/pkgs/by-name/pa/pachyderm/package.nix
index c79d0ca00b8d..fe7b49b712b8 100644
--- a/pkgs/by-name/pa/pachyderm/package.nix
+++ b/pkgs/by-name/pa/pachyderm/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Containerized Data Analytics";
     homepage = "https://www.pachyderm.com/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     mainProgram = "pachctl";
   };
 })
diff --git a/pkgs/by-name/re/redis-dump/package.nix b/pkgs/by-name/re/redis-dump/package.nix
index 269813ff0541..42334fc89b0e 100644
--- a/pkgs/by-name/re/redis-dump/package.nix
+++ b/pkgs/by-name/re/redis-dump/package.nix
@@ -19,7 +19,6 @@ bundlerApp {
     homepage = "https://delanotes.com/redis-dump/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      offline
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ro/rootlesskit/package.nix b/pkgs/by-name/ro/rootlesskit/package.nix
index 30372f44bbcf..c252c68c6bf8 100644
--- a/pkgs/by-name/ro/rootlesskit/package.nix
+++ b/pkgs/by-name/ro/rootlesskit/package.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/rootless-containers/rootlesskit";
     description = ''Kind of Linux-native "fake root" utility, made for mainly running Docker and Kubernetes as an unprivileged user'';
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index e9398f5a93e0..32eaee8bbfc7 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -72,7 +72,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/opencontainers/runc";
     description = "CLI tool for spawning and running containers according to the OCI specification";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     teams = [ lib.teams.podman ];
     platforms = lib.platforms.linux;
     mainProgram = "runc";
diff --git a/pkgs/by-name/sa/sauce-connect/package.nix b/pkgs/by-name/sa/sauce-connect/package.nix
index 27f558f8f3ae..d2b6114a21f3 100644
--- a/pkgs/by-name/sa/sauce-connect/package.nix
+++ b/pkgs/by-name/sa/sauce-connect/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     homepage = "https://docs.saucelabs.com/reference/sauce-connect/";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = builtins.attrNames passthru.sources;
   };
 }
diff --git a/pkgs/by-name/se/selendroid/package.nix b/pkgs/by-name/se/selendroid/package.nix
index 254c7c610f65..656297f77272 100644
--- a/pkgs/by-name/se/selendroid/package.nix
+++ b/pkgs/by-name/se/selendroid/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://selendroid.io/";
     description = "Test automation for native or hybrid Android apps and the mobile web";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/se/selenium-server-standalone/package.nix b/pkgs/by-name/se/selenium-server-standalone/package.nix
index 121bcac0d112..5bed04bafcbd 100644
--- a/pkgs/by-name/se/selenium-server-standalone/package.nix
+++ b/pkgs/by-name/se/selenium-server-standalone/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       coconnor
-      offline
     ];
     mainProgram = "selenium-server";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/se/seyren/package.nix b/pkgs/by-name/se/seyren/package.nix
index d36bf1469e4a..dbdbad552932 100644
--- a/pkgs/by-name/se/seyren/package.nix
+++ b/pkgs/by-name/se/seyren/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/scobal/seyren";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.offline ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index e419031456b5..7c36dc1a8a02 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -172,7 +172,6 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      offline
       pineapplehunter
       tebriel
     ];
diff --git a/pkgs/by-name/t/t/package.nix b/pkgs/by-name/t/t/package.nix
index f642ff0f2317..fd30f6059c74 100644
--- a/pkgs/by-name/t/t/package.nix
+++ b/pkgs/by-name/t/t/package.nix
@@ -16,7 +16,6 @@ bundlerApp {
     homepage = "http://sferik.github.io/t/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/th/thc-hydra/package.nix b/pkgs/by-name/th/thc-hydra/package.nix
index 01fb4d2b1595..b27d967fabb5 100644
--- a/pkgs/by-name/th/thc-hydra/package.nix
+++ b/pkgs/by-name/th/thc-hydra/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/vanhauser-thc/thc-hydra"; # https://www.thc.org/
     changelog = "https://github.com/vanhauser-thc/thc-hydra/raw/v${version}/CHANGES";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/us/usbredir/package.nix b/pkgs/by-name/us/usbredir/package.nix
index 3ac5a524c3b5..7f5287369a23 100644
--- a/pkgs/by-name/us/usbredir/package.nix
+++ b/pkgs/by-name/us/usbredir/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     mainProgram = "usbredirect";
     homepage = "https://www.spice-space.org/usbredir.html";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/va/vault-bin/package.nix b/pkgs/by-name/va/vault-bin/package.nix
index 93394a29f04a..4b7af87f6f6d 100644
--- a/pkgs/by-name/va/vault-bin/package.nix
+++ b/pkgs/by-name/va/vault-bin/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsl11;
     maintainers = with lib.maintainers; [
-      offline
       psyanticy
       Chili-Man
       techknowlogick
diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 08b63e1a92b4..e3022c6b3013 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -80,7 +80,6 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       rushmorem
       lnl7
-      offline
       Chili-Man
       techknowlogick
     ];
diff --git a/pkgs/by-name/wa/wagyu/package.nix b/pkgs/by-name/wa/wagyu/package.nix
index ca9066168651..f0798b440f29 100644
--- a/pkgs/by-name/wa/wagyu/package.nix
+++ b/pkgs/by-name/wa/wagyu/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = [ lib.maintainers.offline ];
+    maintainers = [ ];
     mainProgram = "wagyu";
   };
 })
diff --git a/pkgs/by-name/xc/xca/package.nix b/pkgs/by-name/xc/xca/package.nix
index 1a80b02a34fd..a3afe887aa6b 100644
--- a/pkgs/by-name/xc/xca/package.nix
+++ b/pkgs/by-name/xc/xca/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://hohnstaedt.de/xca/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      offline
       peterhoeg
     ];
     inherit (qt6.qtbase.meta) platforms;
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 0554609b4a47..ce558c18f38f 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -300,7 +300,6 @@ effectiveBuildPythonApplication rec {
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      offline
       numinit
       mvnetbiz
       lucasew
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index d7bc6bb63951..86a7cfeaa8ce 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation {
     mainProgram = "xss-lock";
     maintainers = with lib.maintainers; [
       malyn
-      offline
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/xs/xsuspender/package.nix b/pkgs/by-name/xs/xsuspender/package.nix
index 95db286b02fb..634996ca7afa 100644
--- a/pkgs/by-name/xs/xsuspender/package.nix
+++ b/pkgs/by-name/xs/xsuspender/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xsuspender";
     homepage = "https://kernc.github.io/xsuspender/";
     license = lib.licenses.wtfpl;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ya/yarn/package.nix b/pkgs/by-name/ya/yarn/package.nix
index 7cc9fce699dc..8886be217cab 100644
--- a/pkgs/by-name/ya/yarn/package.nix
+++ b/pkgs/by-name/ya/yarn/package.nix
@@ -55,7 +55,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/yarnpkg/yarn/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
-      offline
       screendriver
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/development/python-modules/carbon/default.nix b/pkgs/development/python-modules/carbon/default.nix
index 76ff891182ec..7ea88b54262f 100644
--- a/pkgs/development/python-modules/carbon/default.nix
+++ b/pkgs/development/python-modules/carbon/default.nix
@@ -64,7 +64,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/graphite-project/carbon/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       basvandijk
     ];
   };
diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 19bf7f0fb368..05c0c0d745e8 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -125,7 +125,6 @@ buildPythonPackage {
     homepage = "http://graphiteapp.org/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       basvandijk
     ];
   };
diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index aff3ee770632..4876ceca3051 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -131,7 +131,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/getpelican/pelican/blob/${src.tag}/docs/changelog.rst";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      offline
       prikhi
     ];
   };
diff --git a/pkgs/development/python-modules/rdbtools/default.nix b/pkgs/development/python-modules/rdbtools/default.nix
index 1dccccdc6aac..c1a4b6b8907a 100644
--- a/pkgs/development/python-modules/rdbtools/default.nix
+++ b/pkgs/development/python-modules/rdbtools/default.nix
@@ -49,6 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/sripathikrishnan/redis-rdb-tools";
     changelog = "https://github.com/sripathikrishnan/redis-rdb-tools/blob/rdbtools-${version}/CHANGES";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index 77131a7aba09..ddab449fb324 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     description = "Convert between TOML, YAML and JSON";
     license = lib.licenses.mit;
     homepage = "https://github.com/dbohdan/remarshal";
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
     mainProgram = "remarshal";
   };
 }
diff --git a/pkgs/development/python-modules/whisper/default.nix b/pkgs/development/python-modules/whisper/default.nix
index b42a8ccb8055..3b872dbe99cd 100644
--- a/pkgs/development/python-modules/whisper/default.nix
+++ b/pkgs/development/python-modules/whisper/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
       builtins.replaceStrings [ "." ] [ "_" ] version
     }.html";
     maintainers = with lib.maintainers; [
-      offline
       basvandijk
     ];
     license = lib.licenses.asl20;
diff --git a/pkgs/development/tools/compass/default.nix b/pkgs/development/tools/compass/default.nix
index 696547325b94..cbf28b43f425 100644
--- a/pkgs/development/tools/compass/default.nix
+++ b/pkgs/development/tools/compass/default.nix
@@ -19,7 +19,6 @@ bundlerEnv {
     homepage = "https://github.com/Compass/compass";
     license = with lib.licenses; mit;
     maintainers = with lib.maintainers; [
-      offline
       nicknovitski
     ];
     mainProgram = "compass";
diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 43a0cc71034a..0a9f1bac15b1 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -159,7 +159,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Only;
     homepage = "https://grafana.com";
     maintainers = with lib.maintainers; [
-      offline
       fpletz
       globin
       ma27
diff --git a/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix b/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix
index c23a9d65482f..e8430aef3339 100644
--- a/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix
+++ b/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     mainProgram = "jmx_prometheus_httpserver";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
index 3e6d72253e61..1af4c27fe2b5 100644
--- a/pkgs/servers/nosql/influxdb/default.nix
+++ b/pkgs/servers/nosql/influxdb/default.nix
@@ -101,7 +101,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     homepage = "https://influxdata.com/";
     maintainers = with lib.maintainers; [
-      offline
       zimbatm
     ];
   };
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 84a4a0f5e7bb..91cd9715b6fe 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -173,9 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.mongodb.org";
     inherit license;
 
-    maintainers = with lib.maintainers; [
-      offline
-    ];
+    maintainers = [ ];
     platforms = subtractLists systems.doubles.i686 systems.doubles.unix;
   };
 })
diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index a20a52a01e65..e432fc366296 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -34,7 +34,7 @@ let
         nativeBuildInputs = [ unzip ];
         meta = a.meta // {
           platforms = elasticsearch.meta.platforms;
-          maintainers = (a.meta.maintainers or [ ]) ++ (with lib.maintainers; [ offline ]);
+          maintainers = a.meta.maintainers or [ ];
         };
       }
     );
diff --git a/pkgs/tools/misc/fluentd/default.nix b/pkgs/tools/misc/fluentd/default.nix
index d7140f31c836..302fdb25135c 100644
--- a/pkgs/tools/misc/fluentd/default.nix
+++ b/pkgs/tools/misc/fluentd/default.nix
@@ -20,7 +20,6 @@ bundlerEnv {
     homepage = "https://www.fluentd.org/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      offline
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
index 7d09cd140ff6..c61f8d86ac5a 100644
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ b/pkgs/tools/misc/logstash/7.x.nix
@@ -76,7 +76,6 @@ let
       license = if enableUnfree then lib.licenses.elastic20 else lib.licenses.asl20;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [
-        offline
         basvandijk
       ];
     };
diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
index 241cd98f93a8..ef1b9bf7c2f0 100644
--- a/pkgs/tools/networking/flannel/default.nix
+++ b/pkgs/tools/networking/flannel/default.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
     homepage = "https://github.com/flannel-io/flannel";
     maintainers = with lib.maintainers; [
       johanot
-      offline
     ];
     platforms = with lib.platforms; linux;
     mainProgram = "flannel";
diff --git a/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix b/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
index 4bfce881ca0f..d09309bbadcb 100644
--- a/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
+++ b/pkgs/tools/networking/openvpn/openvpn_learnaddress.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Openvpn learn-address script to manage a hosts-like file";
     homepage = "https://gist.github.com/offlinehacker/4058733/";
-    maintainers = [ lib.maintainers.offline ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
index 8ceb33ad19ea..88fda3568660 100644
--- a/pkgs/tools/networking/telepresence/default.nix
+++ b/pkgs/tools/networking/telepresence/default.nix
@@ -59,6 +59,6 @@ pythonPackages.buildPythonPackage rec {
     description = "Local development against a remote Kubernetes or OpenShift cluster";
     mainProgram = "telepresence";
     license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ offline ];
+    maintainers = [ ];
   };
 }
