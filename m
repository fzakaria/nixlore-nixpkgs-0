From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.opensfm: odm-4-unstable-2026-07-13 -> 0.5.1-unstable-2026-07-13
Date: Mon, 25 Aug 2025 07:12:23 +0000
Message-ID: <436700.patch.9a5ac23baa06@nixpkgs.nixlore.dev>
In-Reply-To: <436700@nixpkgs.nixlore.dev>
References: <436700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436700/commits/9a5ac23baa06068eff796c79ddf26853c8acae5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index e26fdaeddaf2..ce6e1ae10513 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -53,7 +53,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opensfm";
-  version = "odm-4-unstable-2026-07-13";
+  version = "0.5.1-unstable-2026-07-13";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -187,7 +187,10 @@ buildPythonPackage (finalAttrs: {
     );
 
     updateScript = nix-update-script {
-      extraArgs = [ "--version=branch" ];
+      extraArgs = [
+        "--version=branch"
+        "--version-regex=v(.*)"
+      ];
     };
   };
 
