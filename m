From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansifilter: 2.22 -> 2.23
Date: Fri, 21 Aug 2026 00:39:05 +0000
Message-ID: <554873.patch.282e2b5f55e2@nixpkgs.nixlore.dev>
In-Reply-To: <554873@nixpkgs.nixlore.dev>
References: <554873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554873/commits/282e2b5f55e2cc248599fbc2870811a26ac6810c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 4e8ad58e7b43..745e150637f8 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ansifilter";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchFromGitLab {
     owner = "saalen";
     repo = "ansifilter";
     tag = finalAttrs.version;
-    hash = "sha256-jCgucC5mHkDwVtTKP92RBStxpouQCR7PHWkDt0y+9BM=";
+    hash = "sha256-mWqpHfTzVMCHPnDFZ26rQusEWKxaMjQxl8xwDyiLBrc=";
   };
 
   nativeBuildInputs = [
