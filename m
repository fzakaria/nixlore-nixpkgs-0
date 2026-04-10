From: "halfwhey" <thehalfwhey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] obsidian-headless: Apply suggestions from code review
Date: Fri, 10 Apr 2026 01:15:05 +0000
Message-ID: <508487.patch.2bbe9237e732@nixpkgs.nixlore.dev>
In-Reply-To: <508487@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487/commits/2bbe9237e73268c2a23507da4920f388f3e232f9
X-GitHub-Login: halfwhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ob/obsidian-headless/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
index 99236c567d44..182777a20a4c 100644
--- a/pkgs/by-name/ob/obsidian-headless/package.nix
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -7,12 +7,11 @@
 buildNpmPackage (finalAttrs: {
   pname = "obsidian-headless";
   version = "0.0.9";
-  revision = "5f51535b744625ee2cf47d61f704d4d9276590b7";
 
   src = fetchFromGitHub {
     owner = "obsidianmd";
     repo = "obsidian-headless";
-    rev = "${finalAttrs.revision}";
+    rev = "5f51535b744625ee2cf47d61f704d4d9276590b7";
     hash = "sha256-RnLiCbAgetMO8pXYNjNW7fPeR8O7/Zz2i/x5OXOL+8U=";
   };
 
@@ -27,8 +26,8 @@ buildNpmPackage (finalAttrs: {
   '';
 
   meta = {
-    description = "Headless client for Obsidian Sync and Obsidian Publish. Sync and publish your vaults from the command line without the desktop app.";
-    homepage = "https://www.npmjs.com/package/obsidian-headless";
+    description = "Headless client for Obsidian Sync and Obsidian Publish. Sync and publish your vaults from the command line without the desktop app";
+    homepage = "https://github.com/obsidianmd/obsidian-headless";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [
       halfwhey
