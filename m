From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyadjoint-ad: add missing dependency sympy
Date: Sun, 01 Mar 2026 18:43:15 +0000
Message-ID: <495572.patch.49526ff0eaa8@nixpkgs.nixlore.dev>
In-Reply-To: <495572@nixpkgs.nixlore.dev>
References: <495572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495572/commits/49526ff0eaa80995c07dcad3b4117ab9ec1b9049
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyadjoint-ad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyadjoint-ad/default.nix b/pkgs/development/python-modules/pyadjoint-ad/default.nix
index c3417350b646..c20a2787f2f8 100644
--- a/pkgs/development/python-modules/pyadjoint-ad/default.nix
+++ b/pkgs/development/python-modules/pyadjoint-ad/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   scipy,
+  sympy,
   checkpoint-schedules,
   pytestCheckHook,
 }:
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     scipy
+    sympy
     checkpoint-schedules
   ];
 
