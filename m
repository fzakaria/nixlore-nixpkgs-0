From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] tcprelay: fix formatting and maintainer order
Date: Wed, 06 May 2026 19:36:38 +0000
Message-ID: <517418.patch.db38f2afa7be@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/db38f2afa7bec5aca694ab706f5ab7ea81894aa0
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 12 ++++++------
 pkgs/tools/networking/tcprelay/default.nix |  7 ++++---
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c076e3a3e6db..3a1ee038036e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25196,6 +25196,12 @@
     github = "shunueda";
     githubId = 62182668;
   };
+  shutdaun = {
+    name = "shutdaun";
+    email = "rostics@hotmail.com";
+    github = "shutdaun";
+    githubId = 274042840;
+  };
   shved = {
     name = "Yury Shvedov";
     email = "mestofel13@gmail.com";
@@ -25220,12 +25226,6 @@
     github = "shymega";
     githubId = 1334592;
   };
-  shutdaun = {
-    name = "shutdaun";
-    email = "rostics@hotmail.com";
-    github = "shutdaun";
-    githubId = 274042840;
-  };
   siddarthkay = {
     email = "siddarthkay@gmail.com";
     github = "siddarthkay";
diff --git a/pkgs/tools/networking/tcprelay/default.nix b/pkgs/tools/networking/tcprelay/default.nix
index b27367c6c920..c5358fb8460f 100644
--- a/pkgs/tools/networking/tcprelay/default.nix
+++ b/pkgs/tools/networking/tcprelay/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, buildGoModule
-, fetchFromGitLab
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
 }:
 
 buildGoModule rec {
