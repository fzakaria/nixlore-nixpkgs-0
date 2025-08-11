From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/84] python3Packages.rosbags: rev -> tag
Date: Mon, 11 Aug 2025 07:14:09 +0000
Message-ID: <432727.patch.575962c78c79@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/575962c78c792172794ea0ce303a79818e9f41dc
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luke Bailey <156000062+baileyluTCD@users.noreply.github.com>
---
 pkgs/development/python-modules/declinate/default.nix | 4 ++--
 pkgs/development/python-modules/rosbags/default.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/declinate/default.nix b/pkgs/development/python-modules/declinate/default.nix
index ed51b39cca11..58bd28b1d53e 100644
--- a/pkgs/development/python-modules/declinate/default.nix
+++ b/pkgs/development/python-modules/declinate/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "declinate";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-JEO/GtbG/yQuj8vJJaWex9mGy6qpWOPHGlKrdG9vt28=";
   };
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   meta = {
     description = "Command line interface generator";
     homepage = "https://gitlab.com/ternaris/declinate";
-    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index 18a4340d1475..b847cff2f6cf 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-EOuvvC6VTnhZA9M6ZKn0TNjbCm+lXH4/TboDS0hcw1A=";
   };
 
@@ -59,7 +59,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pure Python library to read, modify, convert, and write rosbag files";
     homepage = "https://gitlab.com/ternaris/rosbags";
-    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${src.rev}/CHANGES.rst";
+    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
