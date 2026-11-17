From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tautulli: 2.18.2 -> 2.19.1
Date: Tue, 17 Nov 2026 20:31:49 +0000
Message-ID: <589632.patch.2e1520cd499f@nixpkgs.nixlore.dev>
In-Reply-To: <589632@nixpkgs.nixlore.dev>
References: <589632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589632/commits/2e1520cd499fa374e5d4d57f5119c5526a9210bf
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tautulli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tautulli/package.nix b/pkgs/by-name/ta/tautulli/package.nix
index 9c8f951698a8..0c48755f0a34 100644
--- a/pkgs/by-name/ta/tautulli/package.nix
+++ b/pkgs/by-name/ta/tautulli/package.nix
@@ -8,9 +8,11 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tautulli";
-  version = "2.18.2";
+  version = "2.19.1";
   pyproject = false;
 
+  disabled = python3Packages.pythonOlder "3.11";
+
   pythonPath = [ python3Packages.setuptools ];
   nativeBuildInputs = [
     python3Packages.wrapPython
@@ -21,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Tautulli";
     repo = "Tautulli";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-mfQwuLRbMBxp0RWzNCNL38BWtVGos0wYK5UKOEwe88c=";
+    sha256 = "sha256-6ObEmi3J2PfcrQ4pKZu00H5LapLpC/dIYHf+EtMuKag=";
   };
 
   postPatch = ''
