From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xformers: 0.0.30 -> 0.0.32.post2
Date: Sun, 14 Sep 2025 20:55:51 +0000
Message-ID: <442999.patch.a07f1bea9654@nixpkgs.nixlore.dev>
In-Reply-To: <442999@nixpkgs.nixlore.dev>
References: <442999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442999/commits/a07f1bea9654b9f7c79ce6650876e492f5a4bc94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xformers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index fe5836ed207e..102cb4bfc3d1 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -31,7 +31,7 @@
 }:
 let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
-  version = "0.0.30";
+  version = "0.0.32.post2";
 in
 buildPythonPackage {
   pname = "xformers";
@@ -45,7 +45,7 @@ buildPythonPackage {
     repo = "xformers";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-ozaw9z8qnGpZ28LQNtwmKeVnrn7KDWNeJKtT6g6Q/W0=";
+    hash = "sha256-B0rvV9EONWQBNhlQ0UTMZ+VtRO/YmMRRlLrVQHGftPE=";
   };
 
   patches = [ ./0001-fix-allow-building-without-git.patch ];
