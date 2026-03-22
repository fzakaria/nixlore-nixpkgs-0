From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.filebytes: fix `meta.license`
Date: Sun, 22 Mar 2026 10:26:54 +0000
Message-ID: <502166.patch.468b4dc4f9ec@nixpkgs.nixlore.dev>
In-Reply-To: <502166@nixpkgs.nixlore.dev>
References: <502166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502166/commits/468b4dc4f9ec0b8231880b3a5a78f3308f133f16
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sashs/filebytes/blob/v0.10.2/COPYING
---
 pkgs/development/python-modules/filebytes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/filebytes/default.nix b/pkgs/development/python-modules/filebytes/default.nix
index 7cc04c3f03cd..92866eedeaf2 100644
--- a/pkgs/development/python-modules/filebytes/default.nix
+++ b/pkgs/development/python-modules/filebytes/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://scoding.de/filebytes-introduction";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.bsd3;
     description = "Scripts to parse ELF, PE, Mach-O and OAT (Android Runtime)";
     maintainers = with lib.maintainers; [ bennofs ];
   };
