From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] python3Packages.potr: fix homepage
Date: Fri, 25 Sep 2026 22:02:33 +0000
Message-ID: <566979.patch.dee7ab1d8b67@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/dee7ab1d8b67b4507d0e4279e68aa52019fd05af
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/potr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/potr/default.nix b/pkgs/development/python-modules/potr/default.nix
index 50a0a1e6d3fc..7614880eae9f 100644
--- a/pkgs/development/python-modules/potr/default.nix
+++ b/pkgs/development/python-modules/potr/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pure Python OTR implementation";
-    homepage = "http://python-otr.pentabarf.de/";
+    homepage = "https://github.com/python-otr/pure-python-otr";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
   };
