From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: 0.24.0 -> 0.24.1
Date: Tue, 04 Aug 2026 10:15:26 +0000
Message-ID: <549086.patch.4a832dfbecdb@nixpkgs.nixlore.dev>
In-Reply-To: <549086@nixpkgs.nixlore.dev>
References: <549086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549086/commits/4a832dfbecdb5f7a379307d97c94ec9a805fa12f
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index b792f7b02adf..7bc373fbd451 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -35,7 +35,7 @@
 
 buildPythonPackage rec {
   pname = "xonsh";
-  version = "0.24.0";
+  version = "0.24.1";
   pyproject = true;
 
   # PyPI package ships incomplete tests
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     owner = "xonsh";
     repo = "xonsh";
     tag = version;
-    hash = "sha256-lavVT3NRsBtf6efTeZOeFwPiS7VZvsCjVZiQhl17zkE=";
+    hash = "sha256-/uLO0kUHcuRDtHCXPA8t/BzNpLnpUKJZ3G5JI1FLV1Y=";
   };
 
   build-system = [
