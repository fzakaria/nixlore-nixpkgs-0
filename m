From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert: "python3Packages.firedrake: 2025.4.2 -> 20250331.0"
Date: Thu, 28 Aug 2025 06:43:12 +0000
Message-ID: <437807.patch.2a8910c3afdb@nixpkgs.nixlore.dev>
In-Reply-To: <437807@nixpkgs.nixlore.dev>
References: <437807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437807/commits/2a8910c3afdb721a514c9be5c27b3840590a0527
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake/default.nix b/pkgs/development/python-modules/firedrake/default.nix
index 63977170c065..b223e632552c 100644
--- a/pkgs/development/python-modules/firedrake/default.nix
+++ b/pkgs/development/python-modules/firedrake/default.nix
@@ -57,14 +57,14 @@ let
 in
 buildPythonPackage rec {
   pname = "firedrake";
-  version = "20250331.0";
+  version = "2025.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "firedrake";
-    tag = "Firedrake_${version}";
-    hash = "sha256-J0oAZWkzcrgbry5OTG8hKrIgHcwJtzaDw8staOLM9u4=";
+    tag = version;
+    hash = "sha256-bAGmXoHPAdMYJMMQYVq98LYro1Vd+o9pfvXC3BsQUf0=";
   };
 
   postPatch =
