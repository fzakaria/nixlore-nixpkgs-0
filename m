From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.fsrs4anki-helper: 24.06.3-unstable-2026-03-27 -> 24.06.3-unstable-2026-03-30
Date: Sun, 05 Apr 2026 01:24:42 +0000
Message-ID: <506822.patch.1b37cdb689d2@nixpkgs.nixlore.dev>
In-Reply-To: <506822@nixpkgs.nixlore.dev>
References: <506822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506822/commits/1b37cdb689d223398a94aeb529f305a67ca82564
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
index 03db1aedc527..d907594e3796 100644
--- a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
+++ b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
@@ -8,13 +8,13 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "fsrs4anki-helper";
-  version = "24.06.3-unstable-2026-03-27";
+  version = "24.06.3-unstable-2026-03-30";
 
   src = fetchFromGitHub {
     owner = "open-spaced-repetition";
     repo = "fsrs4anki-helper";
-    rev = "de3adb6e4dd15f38e2d2e9ffc5217a86987cda87";
-    hash = "sha256-oW3mWjKno/dTWTurBgiYtTKWdNK4aymmGt+qnNAIh9Y=";
+    rev = "9823596b25e08e41dac06b3a24537dce6538f018";
+    hash = "sha256-Lcl2uNnjw83ShMQaYEniYGi8hyOl3J7H+YR0jaLb5xY=";
   };
 
   postFixup = ''
