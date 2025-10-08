From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.anki-connect: 24.7.25.0 -> 25.9.6.0
Date: Wed, 08 Oct 2025 07:30:05 +0000
Message-ID: <449800.patch.dfb68579ec3b@nixpkgs.nixlore.dev>
In-Reply-To: <449800@nixpkgs.nixlore.dev>
References: <449800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449800/commits/dfb68579ec3b7546a7c530b6434cd9e8fee7b4c4
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/addons/anki-connect/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/anki/addons/anki-connect/default.nix b/pkgs/games/anki/addons/anki-connect/default.nix
index 27a0411e52f7..41c41262ae70 100644
--- a/pkgs/games/anki/addons/anki-connect/default.nix
+++ b/pkgs/games/anki/addons/anki-connect/default.nix
@@ -6,12 +6,12 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "anki-connect";
-  version = "24.7.25.0";
+  version = "25.9.6.0";
   src = fetchFromSourcehut {
     owner = "~foosoft";
     repo = "anki-connect";
     rev = finalAttrs.version;
-    hash = "sha256-N98EoCE/Bx+9QUQVeU64FXHXSek7ASBVv1b9ltJ4G1U=";
+    hash = "sha256-ZPjGqyxTyLg5DtOUPJWCBC/IMfDVxtWt86VeFrsE41k=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
   passthru.updateScript = nix-update-script { };
@@ -20,7 +20,7 @@ anki-utils.buildAnkiAddon (finalAttrs: {
       Enable external applications such as Yomichan to communicate
       with Anki over a simple HTTP API
     '';
-    homepage = "https://foosoft.net/projects/anki-connect/";
+    homepage = "https://git.sr.ht/~foosoft/anki-connect";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ junestepp ];
   };
