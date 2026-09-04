From: "An Long" <aisk1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pick: update repository owner, add aisk as maintainer
Date: Fri, 04 Sep 2026 12:10:30 +0000
Message-ID: <559874.patch.f2e72a3433da@nixpkgs.nixlore.dev>
In-Reply-To: <559874@nixpkgs.nixlore.dev>
References: <559874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559874/commits/f2e72a3433daf6d67b417fe779fa0c56e83f4b78
X-GitHub-Login: aisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pick/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pick/default.nix b/pkgs/development/python-modules/pick/default.nix
index e33be6a35e8b..9f215b1d8ee9 100644
--- a/pkgs/development/python-modules/pick/default.nix
+++ b/pkgs/development/python-modules/pick/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wong2";
+    owner = "aisk";
     repo = "pick";
     tag = "v${finalAttrs.version}";
     hash = "sha256-/cvnDTRS3V9mk1T0zHAqdrDeRuOrnco9UF7luy687BM=";
@@ -26,9 +26,12 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Module to create curses-based interactive selection list in the terminal";
-    homepage = "https://github.com/wong2/pick";
-    changelog = "https://github.com/wong2/pick/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/aisk/pick";
+    changelog = "https://github.com/aisk/pick/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      aisk
+    ];
   };
 })
