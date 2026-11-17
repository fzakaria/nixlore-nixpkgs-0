From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nuitka: fix license
Date: Tue, 17 Nov 2026 05:16:07 +0000
Message-ID: <589330.patch.406f5f011819@nixpkgs.nixlore.dev>
In-Reply-To: <589330@nixpkgs.nixlore.dev>
References: <589330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589330/commits/406f5f011819632628ec88774d57bf59228811b9
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 412e61d8e027..c85534805986 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -48,7 +48,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python compiler with full language support and CPython compatibility";
-    license = lib.licenses.asl20;
+    license = lib.licenses.agpl3Plus;
     homepage = "https://nuitka.net/";
     # never built on darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
