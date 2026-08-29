From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp-vulkan: master-951-f89d9b1 -> master-982-0518b34
Date: Sat, 29 Aug 2026 15:38:01 +0000
Message-ID: <557730.patch.0d8ea2b8c846@nixpkgs.nixlore.dev>
In-Reply-To: <557730@nixpkgs.nixlore.dev>
References: <557730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557730/commits/0d8ea2b8c846701d849c37abba0887f2e168a28d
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
 
