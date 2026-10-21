From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] imgui: 1.91.4 -> 1.93.0
Date: Wed, 21 Oct 2026 05:12:32 +0000
Message-ID: <576692.patch.909b5b0525fb@nixpkgs.nixlore.dev>
In-Reply-To: <576692@nixpkgs.nixlore.dev>
References: <576692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576692/commits/909b5b0525fbd93fc79da038cc2c31fb6bc9b85f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index 2b9f1697608f..ee6b778abebf 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -73,7 +73,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imgui";
-  version = "1.91.4";
+  version = "1.93.0";
   outputs = [
     # Note: no "dev" because vcpkg installs include/ and imgui-config.cmake
     # into different prefixes but expects the merged layout at import time
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ocornut";
     repo = "imgui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
+    hash = "sha256-NCD0li4ECPSFhhU0egSWMiYNBKSJDoB80rSOUiRAQ6c=";
   };
 
   cmakeRules = "${vcpkgSource}/ports/imgui";
