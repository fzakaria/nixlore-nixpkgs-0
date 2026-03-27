From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.fsrs4anki-helper: 24.06.3-unstable-2025-01-28 -> 24.06.3-unstable-2026-03-27
Date: Fri, 27 Mar 2026 03:31:27 +0000
Message-ID: <503940.patch.210e260f6a9e@nixpkgs.nixlore.dev>
In-Reply-To: <503940@nixpkgs.nixlore.dev>
References: <503940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503940/commits/210e260f6a9e8398bd31c752ea82cd07a214bdfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
index 4d0eb7c7cef8..03db1aedc527 100644
--- a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
+++ b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
@@ -8,13 +8,13 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "fsrs4anki-helper";
-  version = "24.06.3-unstable-2025-01-28";
+  version = "24.06.3-unstable-2026-03-27";
 
   src = fetchFromGitHub {
     owner = "open-spaced-repetition";
     repo = "fsrs4anki-helper";
-    rev = "8934a5d53caa68bf688e6b0964c36fb5a87970c0";
-    hash = "sha256-2vDPEXfFeR7z8WMC96bSaDJ2nLN16dZicAVu1Nnq558=";
+    rev = "de3adb6e4dd15f38e2d2e9ffc5217a86987cda87";
+    hash = "sha256-oW3mWjKno/dTWTurBgiYtTKWdNK4aymmGt+qnNAIh9Y=";
   };
 
   postFixup = ''
