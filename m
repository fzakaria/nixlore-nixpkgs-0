From: "Makuru" <makuru@makuru.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-debug-tools: 0.2.20 -> 0.2.22
Date: Sun, 01 Nov 2026 23:46:17 +0000
Message-ID: <582008.patch.d938a9fa1e12@nixpkgs.nixlore.dev>
In-Reply-To: <582008@nixpkgs.nixlore.dev>
References: <582008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582008/commits/d938a9fa1e123c786132dfb1d9c9b16030b5832b
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amd-debug-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
index e3fe2a73c964..22e524c75b05 100644
--- a/pkgs/by-name/am/amd-debug-tools/package.nix
+++ b/pkgs/by-name/am/amd-debug-tools/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "amd-debug-tools";
-  version = "0.2.20";
+  version = "0.2.22";
   pyproject = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git";
     tag = finalAttrs.version;
-    hash = "sha256-JDacCakZC+4N4IDAODWLSuensAtFArl052I4weK/zJQ=";
+    hash = "sha256-k1BRhfaoPGUi4S1njE1qYjvd4fO0Pkzl0iTy8Tkn0tk=";
   };
 
   build-system = with python3Packages; [
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Debug tools for AMD systems";
-    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ samuela ];
     platforms = lib.platforms.linux;
