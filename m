From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.core: 1.16.2 -> 1.16.3
Date: Fri, 03 Apr 2026 09:58:13 +0000
Message-ID: <506254.patch.b1339704bc31@nixpkgs.nixlore.dev>
In-Reply-To: <506254@nixpkgs.nixlore.dev>
References: <506254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506254/commits/b1339704bc31cfb9ef91649734ed9bcf5c6635fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index 0b2ef8ad9d85..d986815ceef3 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-core";
-  version = "1.16.2";
+  version = "1.16.3";
   outputs = [
     "out"
     "dev"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
     tag = "azure-core_${finalAttrs.version}";
-    hash = "sha256-IGhJi8fnNY/NXnZ6ZGclJxG1gEx7BRj9setMaFUJZNQ=";
+    hash = "sha256-1OLyTwjfSunwvDMbMTNw0w8txhJxXthtAVeFf7abrIs=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core";
 
