From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pint-pandas: 0.6 -> 0.7.1
Date: Tue, 26 Aug 2025 14:23:52 +0000
Message-ID: <437125.patch.78c82bf1d55a@nixpkgs.nixlore.dev>
In-Reply-To: <437125@nixpkgs.nixlore.dev>
References: <437125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437125/commits/78c82bf1d55a6e05ce8dfb2888d813ebcb620082
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pint-pandas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pint-pandas/default.nix b/pkgs/development/python-modules/pint-pandas/default.nix
index 44688b331958..45ccbffb456d 100644
--- a/pkgs/development/python-modules/pint-pandas/default.nix
+++ b/pkgs/development/python-modules/pint-pandas/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pint-pandas";
-  version = "0.6";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "hgrecco";
     repo = "pint-pandas";
     tag = version;
-    hash = "sha256-5/Qk6HZlfeKkfSqnVA8aADjJ99SUiurYCqSIUBPFIzc=";
+    hash = "sha256-B8nxGetnYpA+Nuhe//D8n+5g7rPO90Mm1iWswJ0+mPc=";
   };
 
   build-system = [
