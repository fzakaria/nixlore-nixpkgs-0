From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-connect: 25.11.9.0 -> 26.11.22.0
Date: Thu, 22 Oct 2026 10:16:35 +0000
Message-ID: <577271.patch.06056eda9352@nixpkgs.nixlore.dev>
In-Reply-To: <577271@nixpkgs.nixlore.dev>
References: <577271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577271/commits/06056eda9352c376f6ebcdf59140b0ac5beac81d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/anki-connect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/anki-connect/default.nix b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
index f585a5358ecf..dc1b5111b2b5 100644
--- a/pkgs/by-name/an/anki/addons/anki-connect/default.nix
+++ b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
@@ -6,12 +6,12 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "anki-connect";
-  version = "25.11.9.0";
+  version = "26.11.22.0";
   src = fetchFromSourcehut {
     owner = "~foosoft";
     repo = "anki-connect";
     tag = finalAttrs.version;
-    hash = "sha256-cnAH4qIuxSJIM7vmSDU+eppnRi6Out9oSWHBHKCGLZI=";
+    hash = "sha256-2RPyzT42cJBU2lp/SWMQ6beOLFzXo2V0SVKs5MkqEg4=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   passthru.updateScript = gitUpdater { };
