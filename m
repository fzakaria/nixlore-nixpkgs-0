From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyroaring: 1.1.0 -> 1.2.0
Date: Tue, 13 Oct 2026 08:46:58 +0000
Message-ID: <573531.patch.22aa887aa6a0@nixpkgs.nixlore.dev>
In-Reply-To: <573531@nixpkgs.nixlore.dev>
References: <573531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573531/commits/22aa887aa6a0b8d536d8a33c422f947f1e2f09d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyroaring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 7e13361143c7..d7c78f754dd0 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyroaring";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Ezibenroc";
     repo = "PyRoaringBitMap";
     tag = version;
-    hash = "sha256-hCllqGcyPRVC7Bh4gvXv0NYRCD7Hqh0OMB6Ab3miA6o=";
+    hash = "sha256-+nYeI791dQeHjalXv6cPyBZsAN4YJpaNbzcoh4fTVF4=";
   };
 
   build-system = [
