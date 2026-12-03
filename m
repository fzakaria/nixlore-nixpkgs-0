From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.pykodi: 0.2.7 -> 0.5.0
Date: Thu, 03 Dec 2026 01:25:30 +0000
Message-ID: <596878.patch.d9056803027a@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/d9056803027ab8560d553c80643601a2b30b23f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykodi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykodi/default.nix b/pkgs/development/python-modules/pykodi/default.nix
index 17e04de1a73e..cfc447d5dabe 100644
--- a/pkgs/development/python-modules/pykodi/default.nix
+++ b/pkgs/development/python-modules/pykodi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pykodi";
-  version = "0.2.7";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2fFkbZZ3RXMolaaGpkvvVfSYtNNB1bTsoRCin3GnVKM=";
+    hash = "sha256-zz0vR29nVeAXAoih0QBHv/S/9WezBLJCR+iw9+Iki5A=";
   };
 
   propagatedBuildInputs = [
