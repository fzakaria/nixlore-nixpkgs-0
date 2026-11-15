From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp-vulkan: master-1104-5dcfa79 -> master-1133-52491bd
Date: Sun, 15 Nov 2026 01:37:37 +0000
Message-ID: <588425.patch.a6ad3be84091@nixpkgs.nixlore.dev>
In-Reply-To: <588425@nixpkgs.nixlore.dev>
References: <588425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588425/commits/a6ad3be840917db23485edae8bb8f54abe3c1604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 4973e95ea7f0..476476d88b9a 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -41,7 +41,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "master-1104-5dcfa79";
+  version = "master-1133-52491bd";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
     tag = finalAttrs.version;
-    hash = "sha256-8kHsl8tL+2VVApOC2Gs/zMVpInYUbAnnXhq/C+jSAWo=";
+    hash = "sha256-3xvPniHfAOEgkReP/k1v0vXTEo0wyKDo49WiuaLChY0=";
     fetchSubmodules = true;
   };
 
