From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aligator: remove suitesparse
Date: Tue, 17 Feb 2026 20:34:20 +0000
Message-ID: <491488.patch.ecea3af07db9@nixpkgs.nixlore.dev>
In-Reply-To: <491488@nixpkgs.nixlore.dev>
References: <491488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491488/commits/ecea3af07db963c2863d075ff46bd98da2b6567c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/Simple-Robotics/aligator/pull/345
---
 pkgs/by-name/al/aligator/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
index 811942810136..7905a26f7384 100644
--- a/pkgs/by-name/al/aligator/package.nix
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -17,7 +17,6 @@
   mimalloc,
 
   # propagatedBuildInputs
-  suitesparse,
   crocoddyl,
   pinocchio,
 
@@ -62,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     crocoddyl
     pinocchio
-    suitesparse
   ];
 
   checkInputs = [
