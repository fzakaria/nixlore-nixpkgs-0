From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.recolor: 3.1 -> 3.3
Date: Sun, 07 Dec 2025 14:23:25 +0000
Message-ID: <468690.patch.d5540ef4b147@nixpkgs.nixlore.dev>
In-Reply-To: <468690@nixpkgs.nixlore.dev>
References: <468690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468690/commits/d5540ef4b1479dbb016d43f7786a8ca39399e28c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/recolor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/recolor/default.nix b/pkgs/by-name/an/anki/addons/recolor/default.nix
index 3a6fd9e05910..fb89a3ffaaea 100644
--- a/pkgs/by-name/an/anki/addons/recolor/default.nix
+++ b/pkgs/by-name/an/anki/addons/recolor/default.nix
@@ -6,13 +6,13 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "recolor";
-  version = "3.1";
+  version = "3.3";
   src = fetchFromGitHub {
     owner = "AnKing-VIP";
     repo = "AnkiRecolor";
     tag = finalAttrs.version;
     sparseCheckout = [ "src/addon" ];
-    hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
+    hash = "sha256-Rfie1m4wfwZvmxxFngt1tky1j5dIZKX7c64A1pSbE3c=";
   };
   sourceRoot = "${finalAttrs.src.name}/src/addon";
   passthru.updateScript = nix-update-script { };
