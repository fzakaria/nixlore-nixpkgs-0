From: "neo" <chojs990222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ec: 0.2.0 -> 0.3.1
Date: Wed, 11 Mar 2026 02:22:23 +0000
Message-ID: <498703.patch.32b472249708@nixpkgs.nixlore.dev>
In-Reply-To: <498703@nixpkgs.nixlore.dev>
References: <498703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498703/commits/32b4722497080ac249ce8b40f23c0a8cb8f57eb4
X-GitHub-Login: chojs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update changelog
---
 pkgs/by-name/ec/ec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/ec/package.nix b/pkgs/by-name/ec/ec/package.nix
index 98ff0bd61e68..79cc198e34ef 100644
--- a/pkgs/by-name/ec/ec/package.nix
+++ b/pkgs/by-name/ec/ec/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ec";
-  version = "0.2.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "ec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vpl9Gz/DVjdplx80oQsTbH2hTS/3Y7dKZw4x52V6wJU=";
+    hash = "sha256-tnOr0AVPwEm9gONa7gl3TzhPC5/1WEAbW7Ew5/mNn5U=";
   };
 
   vendorHash = "sha256-bV5y8zKculYULkFl9J95qebLOzdTT/LuYycqMmHKZ+g=";
@@ -53,7 +53,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Easy terminal-native 3-way git conflict resolver vim-like workflow";
     homepage = "https://github.com/chojs23/ec";
-    changelog = "https://github.com/chojs23/ec/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/chojs23/ec/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kpbaks ];
     mainProgram = "ec";
