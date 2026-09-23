From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb{,2-server}: fix license
Date: Wed, 23 Sep 2026 22:09:10 +0000
Message-ID: <566337.patch.3d936cbb36dc@nixpkgs.nixlore.dev>
In-Reply-To: <566337@nixpkgs.nixlore.dev>
References: <566337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566337/commits/3d936cbb36dcdfdaf41aced1b01dd818c47a60d9
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb/package.nix         | 5 ++++-
 pkgs/by-name/in/influxdb2-server/package.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
index ebc43fc75966..82e88bc401cd 100644
--- a/pkgs/by-name/in/influxdb/package.nix
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -100,7 +100,10 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Open-source distributed time series database";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     homepage = "https://influxdata.com/";
     maintainers = with lib.maintainers; [
       zimbatm
diff --git a/pkgs/by-name/in/influxdb2-server/package.nix b/pkgs/by-name/in/influxdb2-server/package.nix
index 9142e2217731..e5bd62b4885f 100644
--- a/pkgs/by-name/in/influxdb2-server/package.nix
+++ b/pkgs/by-name/in/influxdb2-server/package.nix
@@ -138,7 +138,10 @@ buildGoModule {
 
   meta = {
     description = "Open-source distributed time series database";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     homepage = "https://influxdata.com/";
     maintainers = [ ];
   };
