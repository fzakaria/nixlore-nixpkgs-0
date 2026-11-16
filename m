From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-health-api: 0.10.0 -> 1.1.0
Date: Mon, 16 Nov 2026 11:55:11 +0000
Message-ID: <588979.patch.c2089b59de03@nixpkgs.nixlore.dev>
In-Reply-To: <588979@nixpkgs.nixlore.dev>
References: <588979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588979/commits/c2089b59de03b156091d646fb17911f628400da7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-health-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-health-api/default.nix b/pkgs/development/python-modules/google-health-api/default.nix
index 0dce26966751..7c1a4a217fba 100644
--- a/pkgs/development/python-modules/google-health-api/default.nix
+++ b/pkgs/development/python-modules/google-health-api/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-health-api";
-  version = "0.10.0";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "allenporter";
     repo = "python-google-health-api";
     tag = finalAttrs.version;
-    hash = "sha256-iuCbplWZ+OPA5YH81PTFHqIwRRs5DkeHFTgPvQZVYb0=";
+    hash = "sha256-y5pKyrenGryp1grs3PMG2wT9B418NTvV/vSPs9p/zso=";
   };
 
   build-system = [ setuptools ];
