From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyfa: 2.69.0 -> 2.69.2
Date: Tue, 13 Oct 2026 00:27:15 +0000
Message-ID: <573423.patch.7170a67446e1@nixpkgs.nixlore.dev>
In-Reply-To: <573423@nixpkgs.nixlore.dev>
References: <573423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573423/commits/7170a67446e1227360d5e40f91f6cab618b9f632
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyfa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
index ecf1c552f170..495bbae0737d 100644
--- a/pkgs/by-name/py/pyfa/package.nix
+++ b/pkgs/by-name/py/pyfa/package.nix
@@ -11,7 +11,7 @@
   copyDesktopItems,
 }:
 let
-  version = "2.69.0";
+  version = "2.69.2";
 in
 python3Packages.buildPythonApplication rec {
   inherit version;
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     owner = "pyfa-org";
     repo = "Pyfa";
     tag = "v${version}";
-    hash = "sha256-sLZ5907hsiYerYDKOWrBfnoNueqg7lbff0e1Eh4ia0g=";
+    hash = "sha256-Zf4Vjcp731AZOeHi+S9hJRkoVMf6wbSv0bZoY93ZEzI=";
   };
 
   patches = [ ./dark-theme-wxpython-4.2-compat.patch ];
