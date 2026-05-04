From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.peppercorn: set license
Date: Mon, 04 May 2026 11:36:30 +0000
Message-ID: <516474.patch.e604511aae07@nixpkgs.nixlore.dev>
In-Reply-To: <516474@nixpkgs.nixlore.dev>
References: <516474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516474/commits/e604511aae073560ed541b33c38f205f5b5952f3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/Pylons/peppercorn/blob/master/LICENSE.txt
---
 pkgs/development/python-modules/peppercorn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/peppercorn/default.nix b/pkgs/development/python-modules/peppercorn/default.nix
index e93f7e5ef44c..a47eb71111ef 100644
--- a/pkgs/development/python-modules/peppercorn/default.nix
+++ b/pkgs/development/python-modules/peppercorn/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
     homepage = "https://docs.pylonsproject.org/projects/peppercorn/en/latest/";
     maintainers = [ ];
     platforms = lib.platforms.all;
+    license = lib.licenses.bsd3Modification;
   };
 }
