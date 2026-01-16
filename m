From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.storage-queues: 12.5.0 -> 12.6.0
Date: Fri, 16 Jan 2026 14:08:20 +0000
Message-ID: <480706.patch.6804754127a7@nixpkgs.nixlore.dev>
In-Reply-To: <480706@nixpkgs.nixlore.dev>
References: <480706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480706/commits/6804754127a7f678a50167060e1a25d7db272a68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/azure-sdk-for-cpp/storage-queues.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
index ef8cf9188416..d5be5a4e4e30 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/storage-queues.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-storage-queues";
-  version = "12.5.0";
+  version = "12.6.0";
   outputs = [
     "out"
     "dev"
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
-    tag = "azure-storage-queues_12.5.0";
-    hash = "sha256-u+zaMoX64GcTKE7QIF5WyENTogLBMTCenoI8hPY7m08=";
+    tag = "azure-storage-queues_${finalAttrs.version}";
+    hash = "sha256-cycBXSvc3G8TdLnI4Ht1lBd9ndPOjxWFQA54a24iUsY=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/storage/azure-storage-queues";
 
