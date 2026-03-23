From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove farcaller
Date: Mon, 23 Mar 2026 20:36:36 +0000
Message-ID: <502807.patch.1169b8dd8f2e@nixpkgs.nixlore.dev>
In-Reply-To: <502807@nixpkgs.nixlore.dev>
References: <502807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502807/commits/1169b8dd8f2ec8f1ba4df2a3c99ffa4ff55ad0fb
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                         | 6 ------
 pkgs/by-name/al/ali/package.nix                         | 2 +-
 pkgs/by-name/ba/badger/package.nix                      | 2 +-
 pkgs/by-name/cq/cq/package.nix                          | 2 +-
 pkgs/by-name/ov/ov/package.nix                          | 4 +---
 pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix | 2 +-
 pkgs/by-name/re/resgate/package.nix                     | 2 +-
 pkgs/by-name/tu/tubekit-unwrapped/package.nix           | 2 +-
 8 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48b14d633b6f..ac3ee148d8cf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8516,12 +8516,6 @@
     name = "Fang-Pen Lin";
     keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
   };
-  farcaller = {
-    name = "Vladimir Pouzanov";
-    email = "farcaller@gmail.com";
-    github = "farcaller";
-    githubId = 693;
-  };
   fare = {
     email = "fahree@gmail.com";
     github = "fare";
diff --git a/pkgs/by-name/al/ali/package.nix b/pkgs/by-name/al/ali/package.nix
index f8d02e50cd15..cc8ce91e86d8 100644
--- a/pkgs/by-name/al/ali/package.nix
+++ b/pkgs/by-name/al/ali/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/nakabonne/ali/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
     mainProgram = "ali";
     # Broken on darwin for Go toolchain > 1.22, with error:
     # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'
diff --git a/pkgs/by-name/ba/badger/package.nix b/pkgs/by-name/ba/badger/package.nix
index 88fc67f01b38..90643e18ae4d 100644
--- a/pkgs/by-name/ba/badger/package.nix
+++ b/pkgs/by-name/ba/badger/package.nix
@@ -26,6 +26,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/dgraph-io/badger";
     license = lib.licenses.asl20;
     mainProgram = "badger";
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
index d0b44ed69dfd..5a55258c74f2 100644
--- a/pkgs/by-name/cq/cq/package.nix
+++ b/pkgs/by-name/cq/cq/package.nix
@@ -37,7 +37,7 @@ buildGraalvmNativeImage (finalAttrs: {
     homepage = "https://github.com/markus-wa/cq";
     changelog = "https://github.com/markus-wa/cq/releases/releases/tag/${finalAttrs.version}";
     license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "cq";
   };
diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
index 06294835c3b0..f0d910e73877 100644
--- a/pkgs/by-name/ov/ov/package.nix
+++ b/pkgs/by-name/ov/ov/package.nix
@@ -73,9 +73,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://noborus.github.io/ov";
     changelog = "https://github.com/noborus/ov/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      farcaller
-    ];
+    maintainers = [ ];
     mainProgram = "ov";
   };
 })
diff --git a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
index a23ee6ae1384..2f6862ac6dcd 100644
--- a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
@@ -29,6 +29,6 @@ buildGoModule (finalAttrs: {
     description = "Prometheus metrics exporter for libvirt";
     homepage = "https://github.com/Tinkoff/libvirt-exporter";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/re/resgate/package.nix b/pkgs/by-name/re/resgate/package.nix
index 5fa3428e28e3..433b64771c31 100644
--- a/pkgs/by-name/re/resgate/package.nix
+++ b/pkgs/by-name/re/resgate/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     description = "Realtime API Gateway used with NATS to build REST, real time, and RPC APIs";
     homepage = "https://resgate.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
     mainProgram = "resgate";
   };
 })
diff --git a/pkgs/by-name/tu/tubekit-unwrapped/package.nix b/pkgs/by-name/tu/tubekit-unwrapped/package.nix
index 340c05b60f53..4d02743474db 100644
--- a/pkgs/by-name/tu/tubekit-unwrapped/package.nix
+++ b/pkgs/by-name/tu/tubekit-unwrapped/package.nix
@@ -23,6 +23,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/reconquest/tubekit";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ farcaller ];
+    maintainers = [ ];
   };
 })
