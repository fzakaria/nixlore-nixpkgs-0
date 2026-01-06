From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfie: fix license
Date: Tue, 06 Jan 2026 15:28:19 +0000
Message-ID: <477469.patch.a959cf85ef08@nixpkgs.nixlore.dev>
In-Reply-To: <477469@nixpkgs.nixlore.dev>
References: <477469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477469/commits/a959cf85ef081bb1adc98262bdadc712204157a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8947d14077830db873bcd04b595184a5cffb16a)
---
 pkgs/by-name/gf/gfie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
index efd8202a761e..81f0a0052ce6 100644
--- a/pkgs/by-name/gf/gfie/package.nix
+++ b/pkgs/by-name/gf/gfie/package.nix
@@ -40,9 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
+    description = "Powerful image editor, especially suitable for creating icons, cursors, animations and icon libraries";
     homepage = "https://greenfishsoftware.org/gfie.php";
-    license = with lib.licenses; [ gpl3 ];
+    license = with lib.licenses; [ unfree ];
     maintainers = with lib.maintainers; [ pluiedev ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "gfie";
