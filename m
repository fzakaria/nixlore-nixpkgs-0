From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-health-api: 0.8.0 -> 0.10.0
Date: Fri, 21 Aug 2026 00:13:44 +0000
Message-ID: <554869.patch.dd4208504805@nixpkgs.nixlore.dev>
In-Reply-To: <554869@nixpkgs.nixlore.dev>
References: <554869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554869/commits/dd4208504805aa9ac503c6cb5fa879fafeebac6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-health-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-health-api/default.nix b/pkgs/development/python-modules/google-health-api/default.nix
index 043d5081e6cd..0dce26966751 100644
--- a/pkgs/development/python-modules/google-health-api/default.nix
+++ b/pkgs/development/python-modules/google-health-api/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-health-api";
-  version = "0.8.0";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "allenporter";
     repo = "python-google-health-api";
     tag = finalAttrs.version;
-    hash = "sha256-EyHQ2pNjz1GjwxgogyYCnr+oyloqJe6Qa2KhonW4xwY=";
+    hash = "sha256-iuCbplWZ+OPA5YH81PTFHqIwRRs5DkeHFTgPvQZVYb0=";
   };
 
   build-system = [ setuptools ];
