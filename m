From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.guidata: enable python 3.14
Date: Wed, 15 Jul 2026 15:19:50 +0000
Message-ID: <542269.patch.cb712ce14105@nixpkgs.nixlore.dev>
In-Reply-To: <542269@nixpkgs.nixlore.dev>
References: <542269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542269/commits/cb712ce141051760a194ec4f3bf71caf27fc51bb
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 is supported since guidata 3.14.1
(https://github.com/PlotPyStack/guidata/issues/97).
---
 pkgs/development/python-modules/guidata/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index bb6d80bdd483..bcd80b043b26 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -41,9 +41,6 @@ buildPythonPackage rec {
     hash = "sha256-iUfZX51Ef1PY7roy9ER8hG34BAhCLs3Sagoasd5BT3E=";
   };
 
-  # https://github.com/PlotPyStack/guidata/issues/97
-  disabled = pythonAtLeast "3.14";
-
   build-system = [
     setuptools
   ];
