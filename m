From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cq: 2024.06.24-12.10 -> 2026.01.09-17.19
Date: Sat, 28 Mar 2026 10:31:31 +0000
Message-ID: <504338.patch.048af6100f1c@nixpkgs.nixlore.dev>
In-Reply-To: <504338@nixpkgs.nixlore.dev>
References: <504338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504338/commits/048af6100f1c7a105cf4393568fec7ef83e62315
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
index d0b44ed69dfd..af509c56bd71 100644
--- a/pkgs/by-name/cq/cq/package.nix
+++ b/pkgs/by-name/cq/cq/package.nix
@@ -8,12 +8,12 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "cq";
-  version = "2024.06.24-12.10";
+  version = "2026.01.09-17.19";
 
   # we need both src (the prebuild jar)
   src = fetchurl {
     url = "https://github.com/markus-wa/cq/releases/download/${finalAttrs.version}/cq.jar";
-    hash = "sha256-iULV+j/AuGVYPYhbOTQTKd3n+VZhWQYBRE6cRiaa1/M=";
+    hash = "sha256-CUErNKworfgKIrOQ7V5vcnudTdZzdVdyA/gsOZUOQBI=";
   };
 
   # and build-src (for the native-image build process)
@@ -21,7 +21,7 @@ buildGraalvmNativeImage (finalAttrs: {
     owner = "markus-wa";
     repo = "cq";
     tag = finalAttrs.version;
-    hash = "sha256-yjAC2obipdmh+JlHzVUTMtTXN2VKe4WKkyJyu2Q93c8=";
+    hash = "sha256-jDhN6eYBOouqBeJ/t5DGA1WELkH1udcuvAGaQKQufiw=";
   };
 
   # copied verbatim from the upstream build script https://github.com/markus-wa/cq/blob/main/package/build-native.sh#L5
