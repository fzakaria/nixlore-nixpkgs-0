From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akku: 1.1.0-unstable-2025-11-08 -> 1.1.0-unstable-2026-01-09
Date: Sat, 21 Feb 2026 17:10:22 +0000
Message-ID: <492820.patch.8237789a9aff@nixpkgs.nixlore.dev>
In-Reply-To: <492820@nixpkgs.nixlore.dev>
References: <492820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492820/commits/8237789a9aff515d97f04335057fc13f57cdd1f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/akku.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index aea754d2ec04..a678914192b6 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "akku";
-  version = "1.1.0-unstable-2025-11-08";
+  version = "1.1.0-unstable-2026-01-09";
 
   src = fetchFromGitLab {
     owner = "akkuscm";
     repo = "akku";
-    rev = "411b79ffb40f5ee3b50a72c5a2d5aea97f023c93";
-    sha256 = "sha256-5e4W33EnKvUoLvTsmTPp3GFZsMZp0p3wDwpD9t3clCk=";
+    rev = "5e57de0e144b283b74bc9b050a4aa6510a1cf28c";
+    sha256 = "sha256-5Z2BBfmw3UQaky/7Y8q0Xa+mOxlpOZXQvsGxErmxZSk=";
   };
 
   nativeBuildInputs = [
