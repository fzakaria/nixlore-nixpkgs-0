From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.4 -> 1.19.5
Date: Wed, 28 Oct 2026 19:27:18 +0000
Message-ID: <580206.patch.35f3b61c1d46@nixpkgs.nixlore.dev>
In-Reply-To: <580206@nixpkgs.nixlore.dev>
References: <580206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580206/commits/35f3b61c1d46762f4bafba074e6f2aaa637d009c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 001d1adcc2a2..a1f552899cc3 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.4";
+  version = "1.19.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MQB0auf5G48tSkxAWHE4o6ldlN9u78/Y5TENtMgqXeE=";
+    hash = "sha256-QtParvUCqFOhEnXaWZcHZ6peF6Mrcli4epAuRZCCFZ8=";
   };
 
   build-system = [ hatchling ];
