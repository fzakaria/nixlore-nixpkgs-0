From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ueberzug: 18.3.1 -> 18.3.2
Date: Tue, 18 Aug 2026 03:30:42 +0000
Message-ID: <553790.patch.108726c874c9@nixpkgs.nixlore.dev>
In-Reply-To: <553790@nixpkgs.nixlore.dev>
References: <553790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553790/commits/108726c874c9caf69f2d9acbdc0fcda4b9adbc5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ueberzug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
index 7b7f0328ceec..a87458e1f46c 100644
--- a/pkgs/development/python-modules/ueberzug/default.nix
+++ b/pkgs/development/python-modules/ueberzug/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "ueberzug";
-  version = "18.3.1";
+  version = "18.3.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-1Lk4E5YwEq2mUnYbIWDhzz9/CCwfXMJ11/TtJ44ugOk=";
+    hash = "sha256-CRDgXsCYzZX2o+0Spigjlo6B/5wVLDaZAe6TDQJ7L3Q=";
   };
 
   build-system = [
