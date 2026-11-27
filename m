From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collision: 3.14.0 -> 3.14.1
Date: Fri, 27 Nov 2026 09:08:20 +0000
Message-ID: <594029.patch.461b287bdb3e@nixpkgs.nixlore.dev>
In-Reply-To: <594029@nixpkgs.nixlore.dev>
References: <594029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594029/commits/461b287bdb3ea64746caf4850016155fd66702a0
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GeopJr/Collision/compare/v3.14.0...v3.14.1
---
 pkgs/by-name/co/collision/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/collision/package.nix b/pkgs/by-name/co/collision/package.nix
index 6db7a98073ce..be9c104352d7 100644
--- a/pkgs/by-name/co/collision/package.nix
+++ b/pkgs/by-name/co/collision/package.nix
@@ -21,13 +21,13 @@
 
 crystal.buildCrystalPackage rec {
   pname = "Collision";
-  version = "3.14.0";
+  version = "3.14.1";
 
   src = fetchFromGitHub {
     owner = "GeopJr";
     repo = "Collision";
     tag = "v${version}";
-    hash = "sha256-GcCqItSHUhhS0yrOM8bMzkVsVHyC97c+yccw5ZP61IU=";
+    hash = "sha256-GmGMUA38GaDrvf+vS56vkHPeQwvdN/IlWUDKtoNs0Z8=";
   };
 
   postPatch = ''
