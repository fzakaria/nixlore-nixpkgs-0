From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.core: 1.16.1 -> 1.16.2
Date: Fri, 23 Jan 2026 05:34:32 +0000
Message-ID: <482930.patch.e1be4674c761@nixpkgs.nixlore.dev>
In-Reply-To: <482930@nixpkgs.nixlore.dev>
References: <482930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482930/commits/e1be4674c761e6adcc25433a037a27f21a8f798f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index a9b2ca39ac43..0b2ef8ad9d85 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-core";
-  version = "1.16.1";
+  version = "1.16.2";
   outputs = [
     "out"
     "dev"
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
-    tag = "azure-core_1.16.1";
-    hash = "sha256-gMINz3bH80l0QYX3iKJlL962WIMujR1wuN+t4t7g7qg=";
+    tag = "azure-core_${finalAttrs.version}";
+    hash = "sha256-IGhJi8fnNY/NXnZ6ZGclJxG1gEx7BRj9setMaFUJZNQ=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core";
 
