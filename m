From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp-cuda: master-951-f89d9b1 -> master-982-0518b34
Date: Sat, 19 Sep 2026 15:05:52 +0000
Message-ID: <564955.patch.02d6479aa8c8@nixpkgs.nixlore.dev>
In-Reply-To: <564955@nixpkgs.nixlore.dev>
References: <564955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564955/commits/02d6479aa8c854484262e9a6965c4b1a6b7c15db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 51f7ca9aa795..c911edb8e3e8 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -41,7 +41,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "master-951-f89d9b1";
+  version = "master-982-0518b34";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
     tag = finalAttrs.version;
-    hash = "sha256-whKYJWqBgBTx06Zx+qb5mxq6ZzBBfrHSXRjeBCCllqE=";
+    hash = "sha256-CbJ4gU06sTUT8U03PHATYe/L8f/jGjWdmEXdQBGm6Uc=";
     fetchSubmodules = true;
   };
 
