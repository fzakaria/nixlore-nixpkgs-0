From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] folder-color-switcher: 1.7.1 -> 1.7.2
Date: Sun, 22 Nov 2026 15:05:38 +0000
Message-ID: <591760.patch.cec979c361ba@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/cec979c361bab7141c4438dd4f6800ca525a2d5c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/folder-color-switcher/compare/856f6f27dfa48ee1ac8d7ec40333e3f892458067...7cd1a730c8c5df4a901eb2e4549d4e35c5e04b7d
---
 pkgs/by-name/fo/folder-color-switcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folder-color-switcher/package.nix b/pkgs/by-name/fo/folder-color-switcher/package.nix
index 3e5be59d577e..4c35125ca1fe 100644
--- a/pkgs/by-name/fo/folder-color-switcher/package.nix
+++ b/pkgs/by-name/fo/folder-color-switcher/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "folder-color-switcher";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "folder-color-switcher";
     # They don't really do tags, this is just a named commit.
-    rev = "856f6f27dfa48ee1ac8d7ec40333e3f892458067";
-    hash = "sha256-nNH8/MIgVk7Y9YyGfN1jjdGJ4DruXu2Lg8+GjQnIggM=";
+    rev = "7cd1a730c8c5df4a901eb2e4549d4e35c5e04b7d";
+    hash = "sha256-oybIWSbp/7VZVJFrHMoDg5IPTMrY383xy0HKilp7q2o=";
   };
 
   nativeBuildInputs = [
