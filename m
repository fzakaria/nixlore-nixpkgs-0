From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] spirv-tools: 1.4.357.0 -> 1.4.363.0
Date: Tue, 29 Sep 2026 07:24:57 +0000
Message-ID: <568165.patch.a7da0ad8ee7d@nixpkgs.nixlore.dev>
In-Reply-To: <568165@nixpkgs.nixlore.dev>
References: <568165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568165/commits/a7da0ad8ee7d82026992e3bdfe27426ee6394420
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Tools/compare/vulkan-sdk-1.4.357.0...vulkan-sdk-1.4.363.0
---
 pkgs/by-name/sp/spirv-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index 9752e21df8c2..e59feabbbff5 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spirv-tools";
-  version = "1.4.357.0";
+  version = "1.4.363.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
     rev = "vulkan-sdk-${finalAttrs.version}";
-    hash = "sha256-ne2JF68MJNriPIiA/fRCb6VYH3vWsoyov4S82QQY2AI=";
+    hash = "sha256-EYMtZe3gcskWKgJ1VTS89poc/RyuzmcnJiOys5qfrwU=";
   };
 
   patches = [
