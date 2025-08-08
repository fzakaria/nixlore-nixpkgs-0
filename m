From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmvs: remove unused breakpad input
Date: Fri, 08 Aug 2025 07:51:21 +0000
Message-ID: <431947.patch.3225149f15fe@nixpkgs.nixlore.dev>
In-Reply-To: <431947@nixpkgs.nixlore.dev>
References: <431947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431947/commits/3225149f15fece1486a6cfc9b4e17fa54b46fa5a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not getting picked up anyway.
---
 pkgs/applications/science/misc/openmvs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
index 4ee25e9739e2..de972e4392a2 100644
--- a/pkgs/applications/science/misc/openmvs/default.nix
+++ b/pkgs/applications/science/misc/openmvs/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   boost,
-  breakpad,
   ceres-solver,
   cgal,
   cmake,
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boostWithZstd
-    breakpad
     ceres-solver
     cgal
     eigen
