From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moocore: 0.3.1 -> 0.3.2
Date: Mon, 20 Jul 2026 22:53:43 +0000
Message-ID: <544001.patch.1c5803b9b6a8@nixpkgs.nixlore.dev>
In-Reply-To: <544001@nixpkgs.nixlore.dev>
References: <544001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544001/commits/1c5803b9b6a882a3f9f97c2813eefa7fa46c88d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moocore/default.nix b/pkgs/development/python-modules/moocore/default.nix
index 4299c5ede83b..6b6de7dd0999 100644
--- a/pkgs/development/python-modules/moocore/default.nix
+++ b/pkgs/development/python-modules/moocore/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "moocore";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "multi-objective";
     repo = "moocore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6KWDnL/efGg8ss4eARQptoTYxxdLYjeg0DgDyEpxZT8=";
+    hash = "sha256-R4CqhvmaMyCKJnF+SfD2HSv5tnsCIC6CMmLTaMBJZIw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
