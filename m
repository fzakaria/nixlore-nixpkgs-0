From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/52] libtensorflow: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:59 +0000
Message-ID: <514227.patch.a3d0e9bcca1d@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/a3d0e9bcca1dc2541d52b0fa5079ec1661d8ce1b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93609ea71b85..20664a7a570c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1598,7 +1598,7 @@ with pkgs;
     charles5
     ;
 
-  libtensorflow = python3.pkgs.tensorflow-build.libtensorflow;
+  libtensorflow = python3Packages.tensorflow-build.libtensorflow;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
