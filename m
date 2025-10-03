From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.adax-local: 0.1.5 -> 0.2.0
Date: Fri, 03 Oct 2025 22:24:22 +0000
Message-ID: <448355.patch.c40cf4b386be@nixpkgs.nixlore.dev>
In-Reply-To: <448355@nixpkgs.nixlore.dev>
References: <448355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448355/commits/c40cf4b386be30c1bbb14f81e0da8667bc671cad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyAdaxLocal/compare/0.1.5...0.2.0
---
 pkgs/development/python-modules/adax-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adax-local/default.nix b/pkgs/development/python-modules/adax-local/default.nix
index 8db965d1da77..45108f46831b 100644
--- a/pkgs/development/python-modules/adax-local/default.nix
+++ b/pkgs/development/python-modules/adax-local/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "adax-local";
-  version = "0.1.5";
+  version = "0.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pyAdaxLocal";
     tag = version;
-    hash = "sha256-V3jSBdYDo32oTAGNTvHJi+GSwlL3keSDhXpNpMoCkWs=";
+    hash = "sha256-HdhatjlN4oUzBV1cf/PfgOJbEks4KBdw4vH8Y/z6efQ=";
   };
 
   propagatedBuildInputs = [
