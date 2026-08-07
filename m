From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] azure-sdk-for-cpp.macro-utils-c: fix version date
Date: Fri, 07 Aug 2026 01:26:01 +0000
Message-ID: <550063.patch.6f7b2f152d20@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/6f7b2f152d20c53858af2e38c6e4f7bcfe16832e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/macro-utils-c/commit/5926caf4e42e98e730e6d03395788205649a3ada was made at 2019-10-17
---
 pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix b/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
index aa9deaeb48d7..d167588259f2 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/macro-utils-c.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
   # Same version as in VCPKG as of February 2025.
   # https://github.com/microsoft/vcpkg/blob/master/ports/azure-macro-utils-c/portfile.cmake
   pname = "azure-macro-utils-c";
-  version = "1.1.0-unstable-2022-01-21";
+  version = "1.1.0-unstable-2019-10-17";
 
   src = fetchFromGitHub {
     owner = "Azure";
