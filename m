From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] imgui: 1.91.4 -> 1.92.7
Date: Mon, 30 Mar 2026 19:51:43 +0000
Message-ID: <505089.patch.e8cc6fb26694@nixpkgs.nixlore.dev>
In-Reply-To: <505089@nixpkgs.nixlore.dev>
References: <505089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505089/commits/e8cc6fb26694478936fbd0990df3cd8214572d36
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index 7af8ec3963a7..0717601e2135 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -72,7 +72,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imgui";
-  version = "1.91.4";
+  version = "1.92.7";
   outputs = [
     # Note: no "dev" because vcpkg installs include/ and imgui-config.cmake
     # into different prefixes but expects the merged layout at import time
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ocornut";
     repo = "imgui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
+    hash = "sha256-wHJliNAMMLpfy2R3weHIPOtaJiZMPxk2S/n7uJPLvzM=";
   };
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
