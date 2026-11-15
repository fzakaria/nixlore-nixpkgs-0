From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-musicpd: 0.9.2 -> 0.9.3
Date: Sun, 15 Nov 2026 21:13:15 +0000
Message-ID: <588750.patch.7dc5f6702014@nixpkgs.nixlore.dev>
In-Reply-To: <588750@nixpkgs.nixlore.dev>
References: <588750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588750/commits/7dc5f670201468c261abf543d338178348290d54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-musicpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-musicpd/default.nix b/pkgs/development/python-modules/python-musicpd/default.nix
index 7839ee0f7be8..3bc5bbea4617 100644
--- a/pkgs/development/python-modules/python-musicpd/default.nix
+++ b/pkgs/development/python-modules/python-musicpd/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "python-musicpd";
-  version = "0.9.2";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_musicpd";
     inherit version;
-    hash = "sha256-RFYIVDTy492sfp68sjO0MFKcHI9Gxt25Ixdu8iiOlTo=";
+    hash = "sha256-STK6PFlYTKfviwN5NOFlVBlneLtq38nheuL5gX+Bbwk=";
   };
 
   build-system = [ setuptools ];
