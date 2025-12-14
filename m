From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: 0-unstable-2025-08-07 -> 0-unstable-2025-12-10
Date: Sun, 14 Dec 2025 20:39:18 +0000
Message-ID: <470836.patch.4f8eedf7cc65@nixpkgs.nixlore.dev>
In-Reply-To: <470836@nixpkgs.nixlore.dev>
References: <470836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470836/commits/4f8eedf7cc6599fd251a2e84fbcc2a524ee3529e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/an/anki/addons/local-audio-yomichan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index a2bee74f9053..d2d0de074fad 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -7,13 +7,13 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "local-audio-yomichan";
-  version = "0-unstable-2025-08-07";
+  version = "0-unstable-2025-12-10";
   src = fetchFromGitHub {
     owner = "yomidevs";
     repo = "local-audio-yomichan";
-    rev = "14d33271303d0f6c99675a0b91f3041c49aba125";
+    rev = "2cbabbc75b4195b75033adf059d2a5ff037f60a6";
     sparseCheckout = [ "plugin" ];
-    hash = "sha256-Ce0ejEWTDMpbhPnOlY18I/hQD4VodkLncvg15VCJ0gI=";
+    hash = "sha256-bsvxossIkZb8SuaNUzQX/xll3yb173TigXnrg5GA390=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   processUserFiles = ''
