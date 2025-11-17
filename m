From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ndi: add ChaosAttractor to maintainers
Date: Mon, 17 Nov 2025 21:30:15 +0000
Message-ID: <462704.patch.9d7f73c74324@nixpkgs.nixlore.dev>
In-Reply-To: <462704@nixpkgs.nixlore.dev>
References: <462704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462704/commits/9d7f73c7432453430c00e3a7c15f5d8a654fab37
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndi-6/package.nix | 5 ++++-
 pkgs/by-name/nd/ndi/package.nix   | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nd/ndi-6/package.nix b/pkgs/by-name/nd/ndi-6/package.nix
index da767ccc7b35..5541a7f23421 100644
--- a/pkgs/by-name/nd/ndi-6/package.nix
+++ b/pkgs/by-name/nd/ndi-6/package.nix
@@ -81,6 +81,9 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ globule655 ];
+    maintainers = with lib.maintainers; [
+      globule655
+      ChaosAttractor
+    ];
   };
 }
diff --git a/pkgs/by-name/nd/ndi/package.nix b/pkgs/by-name/nd/ndi/package.nix
index 81d6381e45f8..81ea008d923c 100644
--- a/pkgs/by-name/nd/ndi/package.nix
+++ b/pkgs/by-name/nd/ndi/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
       "armv7l-linux"
     ];
+    maintainers = with lib.maintainers; [ ChaosAttractor ];
     hydraPlatforms = [ ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
