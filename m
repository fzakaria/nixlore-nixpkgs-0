From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.6.0 -> 5.7.3
Date: Sat, 05 Dec 2026 08:53:26 +0000
Message-ID: <597849.patch.b19bf3056b69@nixpkgs.nixlore.dev>
In-Reply-To: <597849@nixpkgs.nixlore.dev>
References: <597849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597849/commits/b19bf3056b691353446be685deab7115deb827db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index e560e8049c09..cc2d0d4f6993 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.6.0";
+  version = "5.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WOzx1zSYEaxR6aIvLbg2Wz2MZKIXue06Gbg1mA0N6Ck=";
+    hash = "sha256-GgWFb0bQ//E3eInNCC8TKU1L4d/hoFDLDQ+edNhYl8M=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
