From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uavs3d: 1.1-unstable-2023-02-23 -> 1.1-unstable-2025-12-13
Date: Tue, 27 Jan 2026 18:36:43 +0000
Message-ID: <484464.patch.5645ae06e1f4@nixpkgs.nixlore.dev>
In-Reply-To: <484464@nixpkgs.nixlore.dev>
References: <484464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484464/commits/5645ae06e1f4702a3cd8382513320ce05b8b8052
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uavs3d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ua/uavs3d/package.nix b/pkgs/by-name/ua/uavs3d/package.nix
index 47898d8d5ce4..39a0d4c7d612 100644
--- a/pkgs/by-name/ua/uavs3d/package.nix
+++ b/pkgs/by-name/ua/uavs3d/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uavs3d";
-  version = "1.1-unstable-2023-02-23";
+  version = "1.1-unstable-2025-12-13";
 
   src = fetchFromGitHub {
     owner = "uavs3";
     repo = "uavs3d";
-    rev = "1fd04917cff50fac72ae23e45f82ca6fd9130bd8";
-    hash = "sha256-ZSuFgTngOd4NbZnOnw4XVocv4nAR9HPkb6rP2SASLrM=";
+    rev = "0e20d2c291853f196c68922a264bcd8471d75b68";
+    hash = "sha256-SlCGLglBsU3ua406Bnf89c4X80F5B93piF2sAXqtRus=";
   };
 
   cmakeFlags = [
