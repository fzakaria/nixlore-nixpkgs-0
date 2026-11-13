From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lap: 0.5.13 -> 0.5.14
Date: Fri, 13 Nov 2026 20:25:37 +0000
Message-ID: <587824.patch.d0a98e09e443@nixpkgs.nixlore.dev>
In-Reply-To: <587824@nixpkgs.nixlore.dev>
References: <587824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587824/commits/d0a98e09e44316ee4b724871bc1ec3f8c9ece4ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lap/default.nix b/pkgs/development/python-modules/lap/default.nix
index 127685b1c41c..121ed004bae3 100644
--- a/pkgs/development/python-modules/lap/default.nix
+++ b/pkgs/development/python-modules/lap/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "lap";
-  version = "0.5.13";
+  version = "0.5.14";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nv9xaePKRSmVrwSTzCDTVFLEv9BhIsNsBkVxGf+9QRs=";
+    hash = "sha256-BkiL6yVmSaKR3B2LvRGSDI3HDD5hBXZF9oExxHmipUk=";
   };
 
   build-system = [ setuptools ];
