From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.storage-queues: 12.6.0 -> 12.7.0
Date: Fri, 15 May 2026 05:19:14 +0000
Message-ID: <520320.patch.85789ec366b5@nixpkgs.nixlore.dev>
In-Reply-To: <520320@nixpkgs.nixlore.dev>
References: <520320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520320/commits/85789ec366b557bdd0ffab0e28c1f48883723de7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/azure-sdk-for-cpp/storage-queues.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
index d5be5a4e4e30..138976e2d175 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-storage-queues";
-  version = "12.6.0";
+  version = "12.7.0";
   outputs = [
     "out"
     "dev"
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
     tag = "azure-storage-queues_${finalAttrs.version}";
-    hash = "sha256-cycBXSvc3G8TdLnI4Ht1lBd9ndPOjxWFQA54a24iUsY=";
+    hash = "sha256-Bshe0qz/JZJ5ENkZ5Ei2geODDysMSRSzZHcgM8TniWY=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-queues";
 
