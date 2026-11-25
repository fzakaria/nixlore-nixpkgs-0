From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.broadlink-async: 1.2.1 -> 1.4.1
Date: Wed, 25 Nov 2026 09:51:41 +0000
Message-ID: <592962.patch.4d083863081a@nixpkgs.nixlore.dev>
In-Reply-To: <592962@nixpkgs.nixlore.dev>
References: <592962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592962/commits/4d083863081a8d5bf40b9c8b6ed84bf7d7540c1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/broadlink-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/broadlink-async/default.nix b/pkgs/development/python-modules/broadlink-async/default.nix
index 3c1aea0fd40e..fa7f5b2fbce0 100644
--- a/pkgs/development/python-modules/broadlink-async/default.nix
+++ b/pkgs/development/python-modules/broadlink-async/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "broadlink-async";
-  version = "1.2.1";
+  version = "1.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DAB-LABS";
     repo = "broadlink-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AZo0DVRDK6gyV67EUPGujmv73MuXKPi7QPjegGwsl5g=";
+    hash = "sha256-DEI8z5rURkE1vAvcLH52rPPVJ+Z2/N8l5p1S42ndUcA=";
   };
 
   build-system = [ setuptools ];
