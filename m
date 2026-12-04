From: "mobsenpai" <work.velocity806@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant_gui: add qt6.qtsvg to buildInputs
Date: Fri, 04 Dec 2026 20:59:58 +0000
Message-ID: <597651.patch.6d1041fed650@nixpkgs.nixlore.dev>
In-Reply-To: <597651@nixpkgs.nixlore.dev>
References: <597651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597651/commits/6d1041fed65043a6d0795eeaf85f45a9ce52abde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8582d48e478b790b6d118115e75da722890abe1f)
---
 pkgs/by-name/wp/wpa_supplicant_gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wp/wpa_supplicant_gui/package.nix b/pkgs/by-name/wp/wpa_supplicant_gui/package.nix
index 9635409936da..740832414659 100644
--- a/pkgs/by-name/wp/wpa_supplicant_gui/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant_gui/package.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     qt6.qtbase
+    qt6.qtsvg
   ];
 
   nativeBuildInputs = [
