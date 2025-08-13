From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] glasskube: unpin buildGoModule
Date: Wed, 13 Aug 2025 10:59:25 +0000
Message-ID: <433348.patch.8453dbbbe021@nixpkgs.nixlore.dev>
In-Reply-To: <433348@nixpkgs.nixlore.dev>
References: <433348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433348/commits/8453dbbbe021f34bb8679dc0901f15132d203751
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/gl/glasskube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glasskube/package.nix b/pkgs/by-name/gl/glasskube/package.nix
index 73d9b3d4275c..d307897cec11 100644
--- a/pkgs/by-name/gl/glasskube/package.nix
+++ b/pkgs/by-name/gl/glasskube/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo123Module,
+  buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
@@ -37,7 +37,7 @@ let
   };
 
 in
-buildGo123Module rec {
+buildGoModule rec {
   inherit version;
   pname = "glasskube";
 
