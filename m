From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.pystemmer: update homepage
Date: Sat, 06 Jun 2026 22:05:12 +0000
Message-ID: <528957.patch.ef286c76dddb@nixpkgs.nixlore.dev>
In-Reply-To: <528957@nixpkgs.nixlore.dev>
References: <528957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528957/commits/ef286c76dddbd1a41dcafd4ad64fbc5e27871f9a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystemmer/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
index 8e589b2a48ed..cf9d85ec00c0 100644
--- a/pkgs/development/python-modules/pystemmer/default.nix
+++ b/pkgs/development/python-modules/pystemmer/default.nix
@@ -47,8 +47,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Snowball stemming algorithms, for information retrieval";
-    downloadPage = "https://github.com/snowballstem/pystemmer";
-    homepage = "http://snowball.tartarus.org/";
+    homepage = "https://github.com/snowballstem/pystemmer";
     license = with lib.licenses; [
       bsd3
       mit
