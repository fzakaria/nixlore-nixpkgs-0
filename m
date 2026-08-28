From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jna: 5.18.1 -> 5.19.1
Date: Fri, 28 Aug 2026 01:02:11 +0000
Message-ID: <557213.patch.4619bf1ed2fe@nixpkgs.nixlore.dev>
In-Reply-To: <557213@nixpkgs.nixlore.dev>
References: <557213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557213/commits/4619bf1ed2fe2e0900ae4518c8111cc99642dd6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jn/jna/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jn/jna/package.nix b/pkgs/by-name/jn/jna/package.nix
index 9bf9e8beee65..6066be5fd1e3 100644
--- a/pkgs/by-name/jn/jna/package.nix
+++ b/pkgs/by-name/jn/jna/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jna";
-  version = "5.18.1";
+  version = "5.19.1";
 
   src = fetchFromGitHub {
     owner = "java-native-access";
     repo = "jna";
     rev = finalAttrs.version;
-    hash = "sha256-S0magEmA/Gw/26ZdjVnRTOJxBmRiw8DLQg49pRmaUU4=";
+    hash = "sha256-+q/IM4m+sA4DP8gazIjvpm8nEWCMVnl7GZvmQcG7pog=";
   };
 
   nativeBuildInputs = [
