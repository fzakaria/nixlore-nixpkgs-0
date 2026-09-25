From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.persisting-theory: remove homepage
Date: Fri, 25 Sep 2026 21:51:09 +0000
Message-ID: <566973.patch.932d24701e8e@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/932d24701e8e859c3204f7f8a99a8817828a61c6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/persisting-theory/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/persisting-theory/default.nix b/pkgs/development/python-modules/persisting-theory/default.nix
index cd7ac03fc4bd..370f766cde55 100644
--- a/pkgs/development/python-modules/persisting-theory/default.nix
+++ b/pkgs/development/python-modules/persisting-theory/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "persisting_theory" ];
 
   meta = {
-    homepage = "https://code.agate.blue/agate/persisting-theory";
     description = "Automate data discovering and access inside a list of packages";
     license = lib.licenses.bsd3;
     maintainers = [ ];
