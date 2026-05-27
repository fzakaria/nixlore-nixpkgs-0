From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gimp: set meta.donationPage
Date: Wed, 27 May 2026 22:44:00 +0000
Message-ID: <525053.patch.8486f5a5d132@nixpkgs.nixlore.dev>
In-Reply-To: <525053@nixpkgs.nixlore.dev>
References: <525053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525053/commits/8486f5a5d132dad4c769dfa4b178626932c87012
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/graphics/gimp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 26ab57b51e9e..30bdcf05d203 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -367,6 +367,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GNU Image Manipulation Program";
     homepage = "https://www.gimp.org/";
+    donationPage = "https://www.gimp.org/donating/";
     maintainers = with lib.maintainers; [ jtojnar ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
