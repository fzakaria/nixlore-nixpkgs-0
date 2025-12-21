From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glabels-qt: unstable-2021-02-06 -> unstable-2025-12-03
Date: Sun, 21 Dec 2025 00:57:16 +0000
Message-ID: <472847.patch.83acaa98ebd7@nixpkgs.nixlore.dev>
In-Reply-To: <472847@nixpkgs.nixlore.dev>
References: <472847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472847/commits/83acaa98ebd7b4b0ed9caa06d3271c2e6b63a09a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glabels-qt/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index 1bc6e4fe0074..a8aeff04dea0 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -3,24 +3,24 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libsForQt5,
+  qt6,
 }:
 
 stdenv.mkDerivation {
   pname = "glabels-qt";
-  version = "unstable-2021-02-06";
+  version = "unstable-2025-12-03";
 
   src = fetchFromGitHub {
     owner = "jimevins";
     repo = "glabels-qt";
-    rev = "glabels-3.99-master564";
-    hash = "sha256-SdNOkjspqf6NuuIBZDsJneY6PNrIiP4HU46wDpBLt9Y=";
+    tag = "3.99-master602";
+    hash = "sha256-7MQufoU1GBvmZd8FRn331/PwmwQMuZeuFKQqViRI754=";
   };
 
   nativeBuildInputs = [
     cmake
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qttools
+    qt6.wrapQtAppsHook
+    qt6.qttools
   ];
 
   meta = {
