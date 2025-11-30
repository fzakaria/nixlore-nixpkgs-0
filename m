From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyprobables: 0.6.1 -> 0.6.2
Date: Sun, 30 Nov 2025 08:27:12 +0000
Message-ID: <466505.patch.24924dc6630e@nixpkgs.nixlore.dev>
In-Reply-To: <466505@nixpkgs.nixlore.dev>
References: <466505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466505/commits/24924dc6630e3dc443cc8b725fa9c06f9131f443
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprobables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprobables/default.nix b/pkgs/development/python-modules/pyprobables/default.nix
index accb2be4ea0a..d5d63f49ac58 100644
--- a/pkgs/development/python-modules/pyprobables/default.nix
+++ b/pkgs/development/python-modules/pyprobables/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyprobables";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "barrust";
     repo = "pyprobables";
     tag = "v${version}";
-    hash = "sha256-yJUYGfy+d+Xfk1DUDvBeWk0EcNPuW4DcUHx3G3jzEdc=";
+    hash = "sha256-CxxpiYtqoAm81YjL6nTFIk4MnBG+1n3wbnW8u29lQlw=";
   };
 
   build-system = [ setuptools ];
