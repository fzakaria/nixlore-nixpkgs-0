From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] ameba-ls: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:14 +0000
Message-ID: <514908.patch.f11544689fa3@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/f11544689fa3626f1e8af28aa084ecac21727c00
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
index 80abfec72dfe..dffc19c77281 100644
--- a/pkgs/by-name/am/ameba-ls/package.nix
+++ b/pkgs/by-name/am/ameba-ls/package.nix
@@ -14,7 +14,7 @@ crystal.buildCrystalPackage rec {
   version = "0.1.0";
 
   src = fetchFromGitHub {
-    owner = "crystal-lang-tools";
+    owner = "crystal-ameba";
     repo = "ameba-ls";
     tag = "v${version}";
     hash = "sha256-TEHjR+34wrq24XJNLhWZCEzcDEMDlmUHv0iiF4Z6JlI=";
@@ -47,8 +47,8 @@ crystal.buildCrystalPackage rec {
 
   meta = {
     description = "Crystal language server powered by Ameba linter";
-    homepage = "https://github.com/crystal-lang-tools/ameba-ls";
-    changelog = "https://github.com/crystal-lang-tools/ameba-ls/blob/v${version}/CHANGELOG.md";
+    homepage = "https://github.com/crystal-ameba/ameba-ls";
+    changelog = "https://github.com/crystal-ameba/ameba-ls/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
