From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.discid: 1.3.0 -> 1.4.0
Date: Mon, 30 Mar 2026 23:10:20 +0000
Message-ID: <505135.patch.768a8230250b@nixpkgs.nixlore.dev>
In-Reply-To: <505135@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135/commits/768a8230250bf7cc177831778db0492515a167cc
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://python-discid.readthedocs.io/en/v1.4.0/CHANGES.html#changes-in-1-4-0-2026-03-30
---
 pkgs/development/python-modules/discid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index c518fb18842b..5759b2a56acc 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "discid";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-cWChIRrD1qbYIT+4jdPXPjKr5eATNqWkyYWwgql9QzU=";
+    sha256 = "sha256-UP09tEXK60S593Y3d+1JaIw89GM9qZ00DCW5GUlrqLU=";
   };
 
   build-system = [
