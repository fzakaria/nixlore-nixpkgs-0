From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: 0-unstable-2025-04-26 -> 0-unstable-2025-08-07
Date: Tue, 02 Dec 2025 01:41:52 +0000
Message-ID: <467004.patch.71cc00f5ad1e@nixpkgs.nixlore.dev>
In-Reply-To: <467004@nixpkgs.nixlore.dev>
References: <467004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467004/commits/71cc00f5ad1e6c5a7c2befa45d9968533578eaad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/an/anki/addons/local-audio-yomichan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index 7ba361c8590c..a2bee74f9053 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -7,13 +7,13 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "local-audio-yomichan";
-  version = "0-unstable-2025-04-26";
+  version = "0-unstable-2025-08-07";
   src = fetchFromGitHub {
     owner = "yomidevs";
     repo = "local-audio-yomichan";
-    rev = "34750f1d8ca1cb473128fea7976a4d981e5e78a4";
+    rev = "14d33271303d0f6c99675a0b91f3041c49aba125";
     sparseCheckout = [ "plugin" ];
-    hash = "sha256-2gyggcvxParay+1B7Sg2COKyocoxaRO1WTz+ymdRp4w=";
+    hash = "sha256-Ce0ejEWTDMpbhPnOlY18I/hQD4VodkLncvg15VCJ0gI=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   processUserFiles = ''
