From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pqc-audit: 0.2.0 -> 0.4.1
Date: Thu, 13 Aug 2026 12:39:40 +0000
Message-ID: <552281.patch.5c9b2c5f217d@nixpkgs.nixlore.dev>
In-Reply-To: <552281@nixpkgs.nixlore.dev>
References: <552281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552281/commits/5c9b2c5f217d62eb55c7281407bd8f5d8a536449
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pqc-audit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pqc-audit/default.nix b/pkgs/development/python-modules/pqc-audit/default.nix
index d6e7ccf7d82a..9a0f7540a2ff 100644
--- a/pkgs/development/python-modules/pqc-audit/default.nix
+++ b/pkgs/development/python-modules/pqc-audit/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pqc-audit";
-  version = "0.2.0";
+  version = "0.4.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "rauleteee";
     repo = "pqc-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QzkytPYDVwoiISgsNhEbbWPLGRz9JKwiFbX2H5HtosI=";
+    hash = "sha256-6Nm73BvFNh8gxxWBzuvIBCJLCxO2px+H4c9iRYIMxi8=";
   };
 
   build-system = [ setuptools ];
