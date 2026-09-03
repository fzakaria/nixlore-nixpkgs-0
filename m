From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnd-tools: 0-unstable-2021-02-18 -> 0-unstable-2022-08-01
Date: Thu, 03 Sep 2026 09:00:55 +0000
Message-ID: <559447.patch.3a1ba4f75e88@nixpkgs.nixlore.dev>
In-Reply-To: <559447@nixpkgs.nixlore.dev>
References: <559447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559447/commits/3a1ba4f75e88cac706b54cd683cf38b91f4cb475
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the package source and homepage to the active GitLab repository.
---
 pkgs/by-name/dn/dnd-tools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dn/dnd-tools/package.nix b/pkgs/by-name/dn/dnd-tools/package.nix
index e5e6be9eb398..bbe7b2c3316a 100644
--- a/pkgs/by-name/dn/dnd-tools/package.nix
+++ b/pkgs/by-name/dn/dnd-tools/package.nix
@@ -1,26 +1,26 @@
 {
   python3,
-  fetchFromGitHub,
+  fetchFromGitLab,
   fetchpatch,
   lib,
 }:
 
 python3.pkgs.buildPythonApplication {
   pname = "dnd-tools";
-  version = "0-unstable-2021-02-18";
+  version = "0-unstable-2022-08-01";
   pyproject = true;
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
     owner = "savagezen";
     repo = "dnd-tools";
-    rev = "baefb9e4b4b8279be89ec63d256dde9704dee078";
-    sha256 = "1rils3gzbfmwvgy51ah77qihwwbvx50q82lkc1kwcb55b3yinnmj";
+    rev = "faa09f6c01de423c4e592126e24ad929f8a9f164";
+    hash = "sha256-Ues2T3kSVA0/+gBlszZVjGPZMkgIE1Vy0Dy9ZBrpgAg=";
   };
 
   # gives warning every time unless patched, see https://github.com/savagezen/dnd-tools/pull/20
   patches = [
     (fetchpatch {
-      url = "https://github.com/savagezen/dnd-tools/commit/0443f3a232056ad67cfb09eb3eadcb6344659198.patch";
+      url = "https://gitlab.com/savagezen/dnd-tools/-/commit/0443f3a232056ad67cfb09eb3eadcb6344659198.patch";
       sha256 = "00k8rsz2aj4sfag6l313kxbphcb5bjxb6z3aw66h26cpgm4kysp0";
     })
   ];
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication {
   ];
 
   meta = {
-    homepage = "https://github.com/savagezen/dnd-tools";
+    homepage = "https://gitlab.com/savagezen/dnd-tools";
     description = "Set of interactive command line tools for Dungeons and Dragons 5th Edition";
     mainProgram = "dnd-tools";
     license = lib.licenses.agpl3Only;
