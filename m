From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.c-shared-utility: fix version
Date: Tue, 28 Jul 2026 22:38:25 +0000
Message-ID: <546852.patch.7911dd6617cf@nixpkgs.nixlore.dev>
In-Reply-To: <546852@nixpkgs.nixlore.dev>
References: <546852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546852/commits/7911dd6617cf068fa8df41f39d4aed13cf1a159f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/azure-sdk-for-cpp/c-shared-utility.nix          | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix b/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
index 62f2b95eec9e..fe643df1c115 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/c-shared-utility.nix
@@ -13,9 +13,7 @@
 }:
 stdenv.mkDerivation {
   pname = "azure-c-shared-utility";
-  # Same version as in VCPKG as of July 2025.
-  # https://github.com/microsoft/vcpkg/blob/master/ports/azure-c-shared-utility/portfile.cmake
-  version = "LTS_07_2022_Ref02-unstable-2025-03-31";
+  version = "0-unstable-2025-01-28";
 
   src = fetchFromGitHub {
     owner = "Azure";
