From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_firebase-tools:_unpin_nodejs_=E2=88=99_=E2=88=99_no?= =?utf-8?q?dejs_was_pinned_at_22_due_to_https://github.com/firebase/fireba?= =?utf-8?q?se-tools/issues/9781,_now_resolved?=
Date: Wed, 04 Nov 2026 17:55:38 +0000
Message-ID: <583259.patch.05306391e0a8@nixpkgs.nixlore.dev>
In-Reply-To: <583259@nixpkgs.nixlore.dev>
References: <583259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583259/commits/05306391e0a8574253ad083f09d2dd09312ba7eb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firebase-tools/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fi/firebase-tools/package.nix b/pkgs/by-name/fi/firebase-tools/package.nix
index 38dd80559274..5acff5dc2e33 100644
--- a/pkgs/by-name/fi/firebase-tools/package.nix
+++ b/pkgs/by-name/fi/firebase-tools/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
   python3,
   xcbuild,
   nix-update-script,
@@ -12,7 +11,6 @@
 buildNpmPackage rec {
   pname = "firebase-tools";
   version = "15.34.1";
-  nodejs = nodejs_22;
 
   src = fetchFromGitHub {
     owner = "firebase";
