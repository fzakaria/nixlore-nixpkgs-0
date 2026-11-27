From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioabrp: 0.9.0 -> 0.10.0
Date: Fri, 27 Nov 2026 23:35:01 +0000
Message-ID: <594390.patch.a1e130a66655@nixpkgs.nixlore.dev>
In-Reply-To: <594390@nixpkgs.nixlore.dev>
References: <594390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594390/commits/a1e130a66655ebacc94480945d61812decc62709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioabrp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioabrp/default.nix b/pkgs/development/python-modules/aioabrp/default.nix
index 68453d4279eb..caa3b9933042 100644
--- a/pkgs/development/python-modules/aioabrp/default.nix
+++ b/pkgs/development/python-modules/aioabrp/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioabrp";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mtandersson";
     repo = "aioabrp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VeuatqfbYHX6TPdYNI5mA7Mi/2kyUyE8+jPXsaFbRQQ=";
+    hash = "sha256-AzXVEd8LPoP46WLPmvCHB8k4pMry5I0QMI1XmVNJLO8=";
   };
 
   build-system = [
