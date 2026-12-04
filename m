From: "mobsenpai" <work.velocity806@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant_gui: add qt6.qtsvg to buildInputs
Date: Fri, 04 Dec 2026 17:56:28 +0000
Message-ID: <597591.patch.8582d48e478b@nixpkgs.nixlore.dev>
In-Reply-To: <597591@nixpkgs.nixlore.dev>
References: <597591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597591/commits/8582d48e478b790b6d118115e75da722890abe1f
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
