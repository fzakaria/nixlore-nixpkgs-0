From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cypress: 16.1.0 -> 16.2.0
Date: Fri, 11 Sep 2026 11:31:28 +0000
Message-ID: <562252.patch.1755d713c563@nixpkgs.nixlore.dev>
In-Reply-To: <562252@nixpkgs.nixlore.dev>
References: <562252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562252/commits/1755d713c563ab9eb3ae03fde4c9fca2aafe1678
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/cy/cypress/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 592853f5d5af..372f94371d5f 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -19,15 +19,15 @@ let
   availableBinaries = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-dChV9fpt5LGvc/C///EhfZtX5fi5XI/6tLlZ2bBpFdw=";
+      hash = "sha256-Dngj14heqL5h9RVIW7L1Js6FVWCSqt25RTDoB7MPhs0=";
     };
     aarch64-linux = {
       platform = "linux-arm64";
-      hash = "sha256-X8IZMCP/15mEEkCeOoxd/bGOVTQQniS5WjM28CwsES4=";
+      hash = "sha256-MYcp9VpiFDYvb86aGjPmAvij+Vtu8epBvJk4U6Z+tnM=";
     };
     aarch64-darwin = {
       platform = "darwin-arm64";
-      hash = "sha256-hi3Za1TflGJbT5bDTka66qROKSalq1FpLm2KHbxeXLc=";
+      hash = "sha256-CjfdDau1dN27MuBzshFMThIfEMqgRIYrQ8BaLFnidKc=";
     };
   };
   inherit (stdenv.hostPlatform) system;
@@ -37,7 +37,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cypress";
-  version = "16.1.0";
+  version = "16.2.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${finalAttrs.version}/${platform}/cypress.zip";
