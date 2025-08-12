From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hahomematic: 2025.8.3 -> 2025.8.5
Date: Tue, 12 Aug 2025 22:33:39 +0000
Message-ID: <433223.patch.75713c40f548@nixpkgs.nixlore.dev>
In-Reply-To: <433223@nixpkgs.nixlore.dev>
References: <433223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433223/commits/75713c40f5481408990b8ba29cd3ab930fb0be43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 85b26764a106..bdd10ec6d65f 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2025.8.3";
+  version = "2025.8.5";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "SukramJ";
     repo = "hahomematic";
     tag = version;
-    hash = "sha256-BztVWvDUDXTgC1uha7grD4hcWJqKcua4UVgy3KivWSI=";
+    hash = "sha256-jPV0Yhx54WBahCgiFSm5rZMnsomeEtlwWWw/zscq0NQ=";
   };
 
   __darwinAllowLocalNetworking = true;
