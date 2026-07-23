From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.loro: fix meta.changelog
Date: Thu, 23 Jul 2026 23:46:07 +0000
Message-ID: <545072.patch.38e26fd26ebe@nixpkgs.nixlore.dev>
In-Reply-To: <545072@nixpkgs.nixlore.dev>
References: <545072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545072/commits/38e26fd26ebea7ee4b7dffe698b237aebffab457
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
index 290ee93e6b2c..6f19967bd437 100644
--- a/pkgs/development/python-modules/loro/default.nix
+++ b/pkgs/development/python-modules/loro/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   meta = {
     description = "Data collaborative and version-controlled JSON with CRDTs";
     homepage = "https://github.com/loro-dev/loro-py";
-    changelog = "https://github.com/loro-dev/loro-py/releases/tag/${version}";
+    changelog = "https://github.com/loro-dev/loro-py/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dmadisetti
