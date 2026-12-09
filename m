From: "Xitonight" <xitonight@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sesh: 2.34.0 -> 2.36.0
Date: Wed, 09 Dec 2026 23:23:24 +0000
Message-ID: <600090.patch.cee60a81f615@nixpkgs.nixlore.dev>
In-Reply-To: <600090@nixpkgs.nixlore.dev>
References: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090/commits/cee60a81f6150dc3c6d43a2cce822a1e2e392dbb
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ++++++
 pkgs/by-name/se/sesh/package.nix | 9 +++++----
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 915e13a726ef..7d0e01e4bc21 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32896,6 +32896,12 @@
     githubId = 17534323;
     name = "Quentin Vaucher";
   };
+  xitonight = {
+    email = "xitonight@gmail.com";
+    github = "Xitonight";
+    githubId = 94203067;
+    name = "Xitonight";
+  };
   xlambein = {
     email = "xlambein@gmail.com";
     github = "xlambein";
diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
index bcf6d35c76ba..a1d5e754186b 100644
--- a/pkgs/by-name/se/sesh/package.nix
+++ b/pkgs/by-name/se/sesh/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "sesh";
-  version = "2.34.0";
+  version = "2.36.0";
   __structuredAttrs = true;
 
   nativeBuildInputs = [
@@ -20,7 +20,7 @@ buildGo127Module (finalAttrs: {
     owner = "joshmedeski";
     repo = "sesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuG+vcHrMXkHqUUBQrQ5F+DcpszfX/1c+0fHzYe8t/w=";
+    hash = "sha256-55M+bOQv8XzeHsoqZ/Z8NcutX0XK1EUb8kzdNwJCoLM=";
   };
 
   # NOTE: prevent crash when getting vendor deps/hash
@@ -32,7 +32,7 @@ buildGo127Module (finalAttrs: {
     mockery
   '';
 
-  vendorHash = "sha256-8CMqOlq3rAXPpzABxd2pp2DhMOvKAN+jHVZ2bLZUN0w=";
+  vendorHash = "sha256-l7q2N97OYcb8ycUzyt2R40Tg6DXE1SQwjydUOlOgRZo=";
 
   ldflags = [
     "-s"
@@ -45,7 +45,7 @@ buildGo127Module (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Smart session manager for the terminal";
+    description = "Smart multiplexer session manager";
     homepage = "https://github.com/joshmedeski/sesh";
     changelog = "https://github.com/joshmedeski/sesh/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
@@ -53,6 +53,7 @@ buildGo127Module (finalAttrs: {
       gwg313
       randomdude
       t-monaghan
+      xitonight
     ];
     mainProgram = "sesh";
   };
