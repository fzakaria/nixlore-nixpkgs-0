From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_Anytype_0.54.11_=E2=86=92_0.55.4?=
Date: Sat, 16 May 2026 04:22:34 +0000
Message-ID: <518740.c4465551489@nixpkgs.nixlore.dev>
In-Reply-To: <518740@nixpkgs.nixlore.dev>
References: <518740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518740#issuecomment-4465551489
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's where I left off. gl.
```diff
diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 12391fb12824..cd8dd01e619b 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -20 +20 @@ buildNpmPackage (finalAttrs: {
-  version = "0.54.11";
+  version = "0.55.4";
@@ -26 +26 @@ buildNpmPackage (finalAttrs: {
-    hash = "sha256-HF7bP3Ry3djNQnFDl0v6x9hzMpSLMXyI6UBItgGT+DI=";
+    hash = "sha256-8IGVreAM6LVGL6jp23pl3pEL0EFM7qMvmljBb1cnKbE=";
@@ -36 +36 @@ buildNpmPackage (finalAttrs: {
-  npmDepsHash = "sha256-/QWHJ2grw34LOEIDn93WDTEpQH001vVtuQgncR2SRYQ=";
+  npmDepsHash = "";
@@ -58,3 +58,3 @@ buildNpmPackage (finalAttrs: {
-    ./0001-feat-update-Disable-auto-checking-for-updates-and-updating-manually.patch
-    ./0002-remove-grpc-devtools.patch
-    ./0003-remove-desktop-entry.patch
+    #./0001-feat-update-Disable-auto-checking-for-updates-and-updating-manually.patch
+    #./0002-remove-grpc-devtools.patch
+    #./0003-remove-desktop-entry.patch
```
