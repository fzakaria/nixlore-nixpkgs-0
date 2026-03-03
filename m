From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeezelite: 2.0.0.1556 -> 2.0.0.1561
Date: Tue, 03 Mar 2026 14:39:08 +0000
Message-ID: <496230.patch.af78b8bb055a@nixpkgs.nixlore.dev>
In-Reply-To: <496230@nixpkgs.nixlore.dev>
References: <496230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496230/commits/af78b8bb055a8654f34d1a25c9633710ad38ecf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squeezelite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/squeezelite/package.nix b/pkgs/by-name/sq/squeezelite/package.nix
index 38d6f1cd6c56..a40c0c5c690e 100644
--- a/pkgs/by-name/sq/squeezelite/package.nix
+++ b/pkgs/by-name/sq/squeezelite/package.nix
@@ -39,13 +39,13 @@ stdenv.mkDerivation {
   pname = binName;
   # versions are specified in `squeezelite.h`
   # see https://github.com/ralph-irving/squeezelite/issues/29
-  version = "2.0.0.1556";
+  version = "2.0.0.1561";
 
   src = fetchFromGitHub {
     owner = "ralph-irving";
     repo = "squeezelite";
-    rev = "6d571de8fa6dfff23a5a0cbb2c81b402d2c30c31";
-    hash = "sha256-rwiRZaadku4xAAQiloghnmMtRlflgGJ8prEUQJsuR8c=";
+    rev = "e977d1045f5f4c1a51ba0d66387f26fd19a2f42a";
+    hash = "sha256-VY9iMGUgI+VCoadYYnfB8GUItjl/U/hh1pV2yu41miE=";
   };
 
   buildInputs = [
