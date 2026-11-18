From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.fsrs4anki-helper: 26.06.12-unstable-2026-06-08 -> 26.12.02-unstable-2026-12-02
Date: Wed, 18 Nov 2026 11:05:07 +0000
Message-ID: <589885.patch.82f6c2cb6415@nixpkgs.nixlore.dev>
In-Reply-To: <589885@nixpkgs.nixlore.dev>
References: <589885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589885/commits/82f6c2cb6415658967e8dc548724b971ef0d99ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
index 0def2c12142d..2a6cf85cb0bf 100644
--- a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
+++ b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
@@ -8,13 +8,13 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "fsrs4anki-helper";
-  version = "26.06.12-unstable-2026-06-08";
+  version = "26.12.02-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "open-spaced-repetition";
     repo = "fsrs4anki-helper";
-    rev = "29208f220f21ff994c199712a6aaac47636773bf";
-    hash = "sha256-qoOV6cxA+oidHaKtBPVJpoc+/hitoihMRp15+IYcRnw=";
+    rev = "854cd4aeaf1ef4d1492015696d3fe4f102922c91";
+    hash = "sha256-8Xy+l9//i1aQuc5Wl3kKKk0R3yIA7zOylz6jnetrd6o=";
   };
 
   postFixup = ''
