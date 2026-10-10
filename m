From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scapy: 2.7.0 -> 2.8.0
Date: Sat, 10 Oct 2026 09:31:43 +0000
Message-ID: <572429.patch.1fdcb2b0bb00@nixpkgs.nixlore.dev>
In-Reply-To: <572429@nixpkgs.nixlore.dev>
References: <572429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572429/commits/1fdcb2b0bb002d66967bffc381e59fd3d942c5de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
index 942f5f584fe7..f3691ed00b81 100644
--- a/pkgs/development/python-modules/scapy/default.nix
+++ b/pkgs/development/python-modules/scapy/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "scapy";
-  version = "2.7.0";
+  version = "2.8.0";
   format = "setuptools";
 
   disabled = isPyPy;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "secdev";
     repo = "scapy";
     tag = "v${version}";
-    hash = "sha256-Pp7pPfaWyzJGf+soENfOPynN8logc5FM848hyVCcdKk=";
+    hash = "sha256-/FZFMY7FQmBA+Lbs0Vu8aW7nYECRyu+xxOYDcviz23Y=";
   };
 
   patches = lib.optional (!stdenv.hostPlatform.isStatic) ./find-library.patch;
