From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyramid-beaker: set license
Date: Mon, 04 May 2026 11:37:26 +0000
Message-ID: <516475.patch.e93563e6a8bc@nixpkgs.nixlore.dev>
In-Reply-To: <516475@nixpkgs.nixlore.dev>
References: <516475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516475/commits/e93563e6a8bc0130c9122cf07406fafa96c7bafb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/Pylons/pyramid_beaker/blob/master/LICENSE.txt
---
 pkgs/development/python-modules/pyramid-beaker/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid-beaker/default.nix b/pkgs/development/python-modules/pyramid-beaker/default.nix
index 4bec91496e21..bb3c620a27fc 100644
--- a/pkgs/development/python-modules/pyramid-beaker/default.nix
+++ b/pkgs/development/python-modules/pyramid-beaker/default.nix
@@ -33,8 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Beaker session factory backend for Pyramid";
     homepage = "https://docs.pylonsproject.org/projects/pyramid_beaker/en/latest/";
-    # idk, see https://github.com/Pylons/pyramid_beaker/blob/master/LICENSE.txt
-    # license = licenses.mpl20;
+    license = lib.licenses.bsd3Modification;
     maintainers = [ ];
   };
 }
