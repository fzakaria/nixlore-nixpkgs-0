From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons: rev = finalAttrs.version -> tag = finalAttrs.version
Date: Wed, 26 Nov 2025 20:39:07 +0000
Message-ID: <465366.patch.ec0d45453338@nixpkgs.nixlore.dev>
In-Reply-To: <465366@nixpkgs.nixlore.dev>
References: <465366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465366/commits/ec0d45453338ba60fcc041f3cb66160a40a0c45e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix | 2 +-
 pkgs/by-name/an/anki/addons/anki-connect/default.nix        | 2 +-
 pkgs/by-name/an/anki/addons/recolor/default.nix             | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix b/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix
index cdeb7d3d727a..b5fc7bb42373 100644
--- a/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix
+++ b/pkgs/by-name/an/anki/addons/adjust-sound-volume/default.nix
@@ -10,7 +10,7 @@ anki-utils.buildAnkiAddon (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mnogu";
     repo = "adjust-sound-volume";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6reIUz+tHKd4KQpuofLa/tIL5lCloj3yODZ8Cz29jFU=";
   };
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/an/anki/addons/anki-connect/default.nix b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
index 41c41262ae70..eca0e5e943c4 100644
--- a/pkgs/by-name/an/anki/addons/anki-connect/default.nix
+++ b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
@@ -10,7 +10,7 @@ anki-utils.buildAnkiAddon (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~foosoft";
     repo = "anki-connect";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-ZPjGqyxTyLg5DtOUPJWCBC/IMfDVxtWt86VeFrsE41k=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
diff --git a/pkgs/by-name/an/anki/addons/recolor/default.nix b/pkgs/by-name/an/anki/addons/recolor/default.nix
index 3e60b0193904..3a6fd9e05910 100644
--- a/pkgs/by-name/an/anki/addons/recolor/default.nix
+++ b/pkgs/by-name/an/anki/addons/recolor/default.nix
@@ -10,7 +10,7 @@ anki-utils.buildAnkiAddon (finalAttrs: {
   src = fetchFromGitHub {
     owner = "AnKing-VIP";
     repo = "AnkiRecolor";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     sparseCheckout = [ "src/addon" ];
     hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
   };
