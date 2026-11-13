From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: 4.2.6 -> 4.3.0
Date: Fri, 13 Nov 2026 19:19:05 +0000
Message-ID: <587806.patch.ace4b8f3bd6e@nixpkgs.nixlore.dev>
In-Reply-To: <587806@nixpkgs.nixlore.dev>
References: <587806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587806/commits/ace4b8f3bd6e6f4443234a8415e1a6d3e35536e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 387b103ae17e..8e8bebca42ae 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fermyon-spin";
-  version = "4.2.6";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "spinframework";
     repo = "spin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p+o0cC8wO0dRlRjsYeRlunHZLzr7WxTtlaNQWlmkhW0=";
+    hash = "sha256-Hn7NjgLF+66vsUmoZO5+YqXCkL5Aw2Ip7QJ4umoVJCs=";
   };
 
-  cargoHash = "sha256-Fgj38exCyiAg+tE4AXdbDT6WSuY6LhiyQBs2wGA8ZD4=";
+  cargoHash = "sha256-SRqY0eoakW5LN8ZvJXeKBvxbFaZ6ovLg61joFS15Zgo=";
 
   nativeBuildInputs = [
     pkg-config
@@ -48,9 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # The update bot handles this automatically. For doing it manually:
     # curl -s https://api.github.com/repos/spinframework/spin/commits/v${finalAttrs.version} | jq '{ sha: .sha[0:8], date: .commit.committer.date[0:10], ts: .commit.committer.date }'
-    VERGEN_GIT_SHA = "2ecc7e72";
-    VERGEN_GIT_COMMIT_DATE = "2026-10-29";
-    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-10-29T23:46:02Z";
+    VERGEN_GIT_SHA = "83b512fd";
+    VERGEN_GIT_COMMIT_DATE = "2026-11-05";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-11-05T17:34:07Z";
     VERGEN_GIT_BRANCH = "main";
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.buildPlatform.isLinux) {
