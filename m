From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: 4.2.2 -> 4.4
Date: Fri, 13 Nov 2026 14:29:42 +0000
Message-ID: <587705.patch.0419787022b6@nixpkgs.nixlore.dev>
In-Reply-To: <587705@nixpkgs.nixlore.dev>
References: <587705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587705/commits/0419787022b6c4ae207f36dcd69a98648143b650
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index c85534805986..c8595cf25cd5 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "4.2.2";
+  version = "4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     tag = version;
-    hash = "sha256-7xiu5QRvk9UTqcYXvibD9AvfvxmkxzTN1F9vQWJaL7U=";
+    hash = "sha256-8vf3wa5kVJ+5dHGUO5ZTY8PmSO+yMk6tWCXwm8/jqss=";
   };
 
   build-system = [
