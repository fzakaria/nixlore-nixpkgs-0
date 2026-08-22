From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-security: 8.3 -> 8.5
Date: Sat, 22 Aug 2026 17:41:10 +0000
Message-ID: <555458.patch.ee5389d7a566@nixpkgs.nixlore.dev>
In-Reply-To: <555458@nixpkgs.nixlore.dev>
References: <555458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555458/commits/ee5389d7a566801bd01e1b903ac8a816f29ab496
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zope-security/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-security/default.nix b/pkgs/development/python-modules/zope-security/default.nix
index 59d4e9ebffd8..4fe41bdacb01 100644
--- a/pkgs/development/python-modules/zope-security/default.nix
+++ b/pkgs/development/python-modules/zope-security/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "zope-security";
-  version = "8.3";
+  version = "8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.security";
     tag = version;
-    hash = "sha256-iSWSBjtJe4iEvm+VUEWDvRCBdRz1R6m9mlfPLwh01Sk=";
+    hash = "sha256-C72iNEpfV333E/Sg49fdlBSsN05wO7KfbksbKV3ZQYs=";
   };
 
   build-system = [
