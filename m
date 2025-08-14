From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glfw: 3.4 -> 3.5.0
Date: Thu, 14 Aug 2025 03:45:50 +0000
Message-ID: <433549.patch.33eaa6e5fb0b@nixpkgs.nixlore.dev>
In-Reply-To: <433549@nixpkgs.nixlore.dev>
References: <433549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433549/commits/33eaa6e5fb0bc0542954e67f48fdaf3dfab8ef92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glfw3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index d5511c2ad8d3..1462e774b765 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -22,7 +22,7 @@
   withMinecraftPatch ? false,
 }:
 let
-  version = "3.4";
+  version = "3.5.0";
 in
 stdenv.mkDerivation {
   pname = "glfw${lib.optionalString withMinecraftPatch "-minecraft"}";
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     owner = "glfw";
     repo = "GLFW";
     rev = version;
-    hash = "sha256-FcnQPDeNHgov1Z07gjFze0VMz2diOrpbKZCsI96ngz0=";
+    hash = "sha256-sOXq0UtsrYgclLHjsJbmgsVvEIp5WYvyd+Ds0vNt9y4=";
   };
 
   # Fix linkage issues on X11 (https://github.com/NixOS/nixpkgs/issues/142583)
