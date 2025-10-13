From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luminance: 1.1.0 -> 1.2.0
Date: Mon, 13 Oct 2025 09:16:46 +0000
Message-ID: <451608.patch.b4737f9a6871@nixpkgs.nixlore.dev>
In-Reply-To: <451608@nixpkgs.nixlore.dev>
References: <451608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451608/commits/b4737f9a6871046316e9b9e528ebfdba7071d392
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luminance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luminance/package.nix b/pkgs/by-name/lu/luminance/package.nix
index e9b85e10182d..418d661434f4 100644
--- a/pkgs/by-name/lu/luminance/package.nix
+++ b/pkgs/by-name/lu/luminance/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luminance";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "sidevesh";
     repo = "Luminance";
     tag = finalAttrs.version;
-    hash = "sha256-1xDRs+OBzcrB75pILA3ZxIrZEleWVBROBNZz0MsCWnA=";
+    hash = "sha256-3pjcJVd4TY39OQFCGMBRnHddy2LFE5/3ZgimJcUm7/I=";
   };
 
   # Use our own ddcbc-api source
