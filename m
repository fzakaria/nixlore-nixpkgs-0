From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-connect: 25.9.6.0 -> 25.11.9.0
Date: Tue, 02 Dec 2025 14:28:13 +0000
Message-ID: <467143.patch.d961bc5caf88@nixpkgs.nixlore.dev>
In-Reply-To: <467143@nixpkgs.nixlore.dev>
References: <467143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467143/commits/d961bc5caf889f81fcf74026d719fa6f5364faf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/anki-connect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/anki-connect/default.nix b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
index 9f401e93ce60..f585a5358ecf 100644
--- a/pkgs/by-name/an/anki/addons/anki-connect/default.nix
+++ b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
@@ -6,12 +6,12 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "anki-connect";
-  version = "25.9.6.0";
+  version = "25.11.9.0";
   src = fetchFromSourcehut {
     owner = "~foosoft";
     repo = "anki-connect";
     tag = finalAttrs.version;
-    hash = "sha256-ZPjGqyxTyLg5DtOUPJWCBC/IMfDVxtWt86VeFrsE41k=";
+    hash = "sha256-cnAH4qIuxSJIM7vmSDU+eppnRi6Out9oSWHBHKCGLZI=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   passthru.updateScript = gitUpdater { };
