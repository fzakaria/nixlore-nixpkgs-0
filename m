From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.types-appdirs: fix meta.homepage
Date: Sun, 06 Sep 2026 05:49:25 +0000
Message-ID: <560429.patch.43f22b2c4ea5@nixpkgs.nixlore.dev>
In-Reply-To: <560429@nixpkgs.nixlore.dev>
References: <560429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560429/commits/43f22b2c4ea58e39ba911bca3abda80841af9d24
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-appdirs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-appdirs/default.nix b/pkgs/development/python-modules/types-appdirs/default.nix
index e9452dcb5937..9059a6c8238b 100644
--- a/pkgs/development/python-modules/types-appdirs/default.nix
+++ b/pkgs/development/python-modules/types-appdirs/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "PEP 561 type stub package for the appdirs package. It can be used by type-checking tools like mypy, pyright, pytype, PyCharm, etc. to check code that uses appdirs";
-    homepage = "https://pypi.org/project/types-appdirs";
+    homepage = "https://github.com/python/typeshed";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
