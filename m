From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: 3.0.6.2 -> 3.0.6.3
Date: Wed, 10 Dec 2025 16:53:48 +0000
Message-ID: <469645.patch.a058d93e14b4@nixpkgs.nixlore.dev>
In-Reply-To: <469645@nixpkgs.nixlore.dev>
References: <469645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469645/commits/a058d93e14b4d6e62d4051af9701963727ab2990
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61257cac61749178f3311836656a82f1f5e7882d)
---
 pkgs/by-name/du/duplicity/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 2370e7b79704..77e461b6cf53 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -22,14 +22,14 @@
 let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "duplicity";
-    version = "3.0.6.2";
+    version = "3.0.6.3";
     format = "setuptools";
 
     src = fetchFromGitLab {
       owner = "duplicity";
       repo = "duplicity";
       rev = "rel.${version}";
-      hash = "sha256-S0bfE7ddfUsqhobbldu8RSVsOKHtq2ijL/PgDB5e+sw=";
+      hash = "sha256-WY2pQlWlqdsFGONUBdAoJM1sNr+Hu496pThhn8IKSXE=";
     };
 
     patches = [
@@ -84,6 +84,7 @@ let
         pygobject3
         fasteners
         paramiko
+        pexpect
         # Currently marked as broken.
         # pydrive2
       ]
