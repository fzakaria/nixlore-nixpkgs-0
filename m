From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neve: 1.0.0 -> 3.0.0
Date: Wed, 15 Apr 2026 13:12:22 +0000
Message-ID: <510298.patch.fa257ea1454a@nixpkgs.nixlore.dev>
In-Reply-To: <510298@nixpkgs.nixlore.dev>
References: <510298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510298/commits/fa257ea1454a0785b7c7f495105195deb21e8946
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neve/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neve/package.nix b/pkgs/by-name/ne/neve/package.nix
index 474e36a9e6ef..a193b472305f 100644
--- a/pkgs/by-name/ne/neve/package.nix
+++ b/pkgs/by-name/ne/neve/package.nix
@@ -3,20 +3,21 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  perl,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "neve";
-  version = "1.0.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Neve";
     rev = "v${version}";
-    hash = "sha256-ICqAkj7JbQhnJ8U7kYs4EaA7k8hBVP0ZSqc9rWZrzhY=";
+    hash = "sha256-1+9USxixmcH5WCG6PDm2bIcONmNCySBWf0Y/H1eKKK0=";
   };
 
-  cargoHash = "sha256-c5SwgLMHEuXoR11QACUHnMy9paQsNFXLcoVQfXdrLQo=";
+  cargoHash = "sha256-TmJzCaImYJzkbIZAVy/ig4re94mG4X5oDGmBs3Y3xd8=";
 
   cargoBuildFlags = [
     "--package"
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
+    perl
   ];
 
   meta = with lib; {
