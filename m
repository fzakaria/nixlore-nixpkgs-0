From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/84] python3Packages.rosbags: 0.10.10 -> 0.10.11
Date: Mon, 11 Aug 2025 07:14:10 +0000
Message-ID: <432727.patch.4f06421a64ef@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/4f06421a64efabd9ac5fb944f488a0334ad608f1
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/ternaris/rosbags/-/compare/v0.10.10...v0.10.11

Changelog: https://gitlab.com/ternaris/rosbags/-/blob/v0.10.11/CHANGES.rst
---
 pkgs/development/python-modules/rosbags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index b847cff2f6cf..7c2a97aeb49f 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "rosbags";
-  version = "0.10.10";
+  version = "0.10.11";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
     tag = "v${version}";
-    hash = "sha256-EOuvvC6VTnhZA9M6ZKn0TNjbCm+lXH4/TboDS0hcw1A=";
+    hash = "sha256-uHRmeHwNswZt5q+RSlzjqZiXhH6qYAkf8AufrRNbBtY=";
   };
 
   build-system = [
