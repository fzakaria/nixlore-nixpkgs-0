From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.local-audio-yomichan: 0-unstable-2025-12-10 -> 0-unstable-2026-09-09
Date: Fri, 18 Sep 2026 22:56:22 +0000
Message-ID: <564741.patch.4204b8b9416f@nixpkgs.nixlore.dev>
In-Reply-To: <564741@nixpkgs.nixlore.dev>
References: <564741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564741/commits/4204b8b9416f24c591f80f62934e43672a67c639
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/an/anki/addons/local-audio-yomichan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
index d2d0de074fad..365e99eae185 100644
--- a/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
+++ b/pkgs/by-name/an/anki/addons/local-audio-yomichan/default.nix
@@ -7,13 +7,13 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "local-audio-yomichan";
-  version = "0-unstable-2025-12-10";
+  version = "0-unstable-2026-09-09";
   src = fetchFromGitHub {
     owner = "yomidevs";
     repo = "local-audio-yomichan";
-    rev = "2cbabbc75b4195b75033adf059d2a5ff037f60a6";
+    rev = "649fb927751a76078348cf90b22e5382cb8bc24e";
     sparseCheckout = [ "plugin" ];
-    hash = "sha256-bsvxossIkZb8SuaNUzQX/xll3yb173TigXnrg5GA390=";
+    hash = "sha256-sTOVQTAycy+6r69EnA5JhiXEK45tXKdzCUS6tlSekvk=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   processUserFiles = ''
