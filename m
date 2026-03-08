From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ssdp: 1.3.1 -> 1.3.2
Date: Sun, 08 Mar 2026 15:24:58 +0000
Message-ID: <497934.patch.2693e1389e5e@nixpkgs.nixlore.dev>
In-Reply-To: <497934@nixpkgs.nixlore.dev>
References: <497934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497934/commits/2693e1389e5eb3f7b4eab5b7e936f199a7bd6fc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssdp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ssdp/default.nix b/pkgs/development/python-modules/ssdp/default.nix
index 19d6f3a74f51..9ae505985447 100644
--- a/pkgs/development/python-modules/ssdp/default.nix
+++ b/pkgs/development/python-modules/ssdp/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "ssdp";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "ssdp";
     tag = version;
-    hash = "sha256-HsU67vsJvoVyOy2QEq8leYcjl1EVdQ039jN1QyL0XgU=";
+    hash = "sha256-1LO5+lfykaepp+MfS/2mlngobhcV1nZvU19Jb0sbVzk=";
   };
 
   build-system = [
