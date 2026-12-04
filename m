From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lib.platforms: add arm64ec-windows and regenerate
Date: Fri, 04 Dec 2026 15:37:11 +0000
Message-ID: <597544.patch.f793533daf57@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/f793533daf57f9c70685cbba41924c96af185e62
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platforms/generate.nix   | 1 +
 lib/platforms/generated.json | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/lib/platforms/generate.nix b/lib/platforms/generate.nix
index edc87b930932..b4a95441c39e 100644
--- a/lib/platforms/generate.nix
+++ b/lib/platforms/generate.nix
@@ -117,6 +117,7 @@ let
 
     # Windows
     "aarch64-windows"
+    "arm64ec-windows"
     "x86_64-windows"
     "i686-windows"
 
diff --git a/lib/platforms/generated.json b/lib/platforms/generated.json
index 2e03f75c1f35..fdd1007f1a89 100644
--- a/lib/platforms/generated.json
+++ b/lib/platforms/generated.json
@@ -17,6 +17,7 @@
     "arm-none",
     "armv6l-none",
     "aarch64-windows",
+    "arm64ec-windows",
     "aarch64-uefi"
   ],
   "aarch64": [
@@ -28,6 +29,7 @@
     "aarch64_be-none",
     "aarch64-none",
     "aarch64-windows",
+    "arm64ec-windows",
     "aarch64-uefi"
   ],
   "all": [
@@ -106,6 +108,7 @@
     "wasm64-wasip1",
     "wasm32-wasip1",
     "aarch64-windows",
+    "arm64ec-windows",
     "x86_64-windows",
     "i686-windows",
     "aarch64-uefi",
@@ -317,6 +320,7 @@
     "wasm64-wasip1",
     "wasm32-wasip1",
     "aarch64-windows",
+    "arm64ec-windows",
     "x86_64-windows",
     "i686-windows",
     "aarch64-uefi",
@@ -474,6 +478,7 @@
   ],
   "windows": [
     "aarch64-windows",
+    "arm64ec-windows",
     "x86_64-windows",
     "i686-windows"
   ],
