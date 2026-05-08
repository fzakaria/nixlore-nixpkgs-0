From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.fsrs4anki-helper: 24.06.3-unstable-2026-04-14 -> 26.06.12-unstable-2026-06-08
Date: Fri, 08 May 2026 06:17:30 +0000
Message-ID: <517943.patch.8a786fdc140c@nixpkgs.nixlore.dev>
In-Reply-To: <517943@nixpkgs.nixlore.dev>
References: <517943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517943/commits/8a786fdc140c9b3eef6d195376ec7d0f36b648a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
index 00b44473f34f..0def2c12142d 100644
--- a/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
+++ b/pkgs/by-name/an/anki/addons/fsrs4anki-helper/default.nix
@@ -8,13 +8,13 @@
 
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "fsrs4anki-helper";
-  version = "24.06.3-unstable-2026-04-14";
+  version = "26.06.12-unstable-2026-06-08";
 
   src = fetchFromGitHub {
     owner = "open-spaced-repetition";
     repo = "fsrs4anki-helper";
-    rev = "703c99f009fa0465237df248e2c83e43851d95b4";
-    hash = "sha256-yF0hTPdipFwhV1CcEmRRXezxc4754XCnX0HINrCgScQ=";
+    rev = "29208f220f21ff994c199712a6aaac47636773bf";
+    hash = "sha256-qoOV6cxA+oidHaKtBPVJpoc+/hitoihMRp15+IYcRnw=";
   };
 
   postFixup = ''
