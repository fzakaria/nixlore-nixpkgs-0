From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherrytree: 1.7.1 -> 1.7.2
Date: Sat, 22 Aug 2026 21:20:03 +0000
Message-ID: <555512.patch.66eedaf1bf1d@nixpkgs.nixlore.dev>
In-Reply-To: <555512@nixpkgs.nixlore.dev>
References: <555512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555512/commits/66eedaf1bf1de0e6c56a84a3cc5ed6276f8ebc12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherrytree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/cherrytree/package.nix b/pkgs/by-name/ch/cherrytree/package.nix
index 1c767652cd42..94acf177de62 100644
--- a/pkgs/by-name/ch/cherrytree/package.nix
+++ b/pkgs/by-name/ch/cherrytree/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherrytree";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "giuspen";
     repo = "cherrytree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7s2x8bTWljI+UF1z4lBkuTCXuBOCqyt/pOJYWGwXTp8=";
+    hash = "sha256-0x1IXsIvEKFslQaZAnAG1YT81Rk8MZf5vHTXgZ1FbsM=";
   };
 
   nativeBuildInputs = [
