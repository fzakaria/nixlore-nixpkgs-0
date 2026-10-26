From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyqt: 0.2.1 -> 0.2.2
Date: Mon, 26 Oct 2026 11:03:04 +0000
Message-ID: <579178.patch.d059baef278d@nixpkgs.nixlore.dev>
In-Reply-To: <579178@nixpkgs.nixlore.dev>
References: <579178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579178/commits/d059baef278d3ccbcb91655758fff01c4f8a21ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyqt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index ac0767293417..b21305a4a1cb 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anyqt";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ales-erjavec";
     repo = "anyqt";
     tag = finalAttrs.version;
-    hash = "sha256-iDUgu+x9rnpxpHzO7Rf2rJFXsheivrK7HI3FUbomkTU=";
+    hash = "sha256-Fi6Rkhs3Ddxgavfiln2JUeCVjIl8Iycd3ZXeg2jicL8=";
   };
 
   build-system = [ setuptools ];
