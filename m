From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.4.2 -> 5.5.3
Date: Wed, 25 Nov 2026 12:27:45 +0000
Message-ID: <593029.patch.c4cc4d36a413@nixpkgs.nixlore.dev>
In-Reply-To: <593029@nixpkgs.nixlore.dev>
References: <593029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593029/commits/c4cc4d36a4130fc2e79daf2aab33809cdad67b35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index ced1cb11501a..ef5183a18af1 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.4.2";
+  version = "5.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cVgere0TZsRS0wl3YR3rz7APTx6mW/znjAJHeaPXeyU=";
+    hash = "sha256-4/Qgnpb/s0pzkmhrW6TBesu0PH/2Ewrbfhx4+2dXNWs=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
