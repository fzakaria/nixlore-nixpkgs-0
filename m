From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.types-appdirs: shorten description
Date: Sun, 06 Sep 2026 05:49:26 +0000
Message-ID: <560429.patch.f01e46796825@nixpkgs.nixlore.dev>
In-Reply-To: <560429@nixpkgs.nixlore.dev>
References: <560429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560429/commits/f01e4679682597fe3ced432a3af7ceebecb87fbc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-appdirs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-appdirs/default.nix b/pkgs/development/python-modules/types-appdirs/default.nix
index 9059a6c8238b..c834cd6adb0b 100644
--- a/pkgs/development/python-modules/types-appdirs/default.nix
+++ b/pkgs/development/python-modules/types-appdirs/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   meta = {
-    description = "PEP 561 type stub package for the appdirs package. It can be used by type-checking tools like mypy, pyright, pytype, PyCharm, etc. to check code that uses appdirs";
+    description = "PEP 561 type stub package for the appdirs package";
     homepage = "https://github.com/python/typeshed";
     license = lib.licenses.asl20;
     maintainers = [ ];
