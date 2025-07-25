From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mepo:_1.3.3_=E2=86=92_1.3.4?=
Date: Fri, 25 Jul 2025 17:05:15 +0000
Message-ID: <428395.patch.cf5699f78c03@nixpkgs.nixlore.dev>
In-Reply-To: <428395@nixpkgs.nixlore.dev>
References: <428395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428395/commits/cf5699f78c032ea47705793210b0ef2c509a7955
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mepo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/mepo/package.nix b/pkgs/by-name/me/mepo/package.nix
index 12601684e2bb..d4c5b407281e 100644
--- a/pkgs/by-name/me/mepo/package.nix
+++ b/pkgs/by-name/me/mepo/package.nix
@@ -18,23 +18,23 @@
   util-linux,
   xwininfo,
   zenity,
-  zig_0_13,
+  zig_0_14,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mepo";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchFromSourcehut {
     owner = "~mil";
     repo = "mepo";
     rev = finalAttrs.version;
-    hash = "sha256-hEsQpTrj2WCoRgNWdhcUnQRzhI/6BydcbG9kRePstgg=";
+    hash = "sha256-1NE8lADvcxWGi01kxYW2tCOhnVee+T76ITvwSj6M5DM=";
   };
 
   nativeBuildInputs = [
     pkg-config
-    zig_0_13.hook
+    zig_0_14.hook
     makeWrapper
   ];
 
