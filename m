From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ida-settings: 3.4.1 -> 3.5.1
Date: Thu, 02 Jul 2026 10:16:44 +0000
Message-ID: <537758.patch.2d3353bc4dfe@nixpkgs.nixlore.dev>
In-Reply-To: <537758@nixpkgs.nixlore.dev>
References: <537758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537758/commits/2d3353bc4dfeb8311ea5159529eb773c8f11f4d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ida-settings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-settings/default.nix b/pkgs/development/python-modules/ida-settings/default.nix
index 609090e45e7e..1dbe81d800a7 100644
--- a/pkgs/development/python-modules/ida-settings/default.nix
+++ b/pkgs/development/python-modules/ida-settings/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-settings";
-  version = "3.4.1";
+  version = "3.5.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "williballenthin";
     repo = "ida-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YPkJ/yn7ZmEYZJART6oFLO7zIqzgPl2XCq5RfXasFV0=";
+    hash = "sha256-InMHWKshBwkx1xrr6yW/K6EmmifUzuRFGJZhwpwVYqc=";
   };
 
   postPatch = ''
