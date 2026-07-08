From: "penelope zhong" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.impatience: add hideyosh1 as maintainer
Date: Wed, 08 Jul 2026 04:55:32 +0000
Message-ID: <539465.patch.b0e48c1969c1@nixpkgs.nixlore.dev>
In-Reply-To: <539465@nixpkgs.nixlore.dev>
References: <539465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539465/commits/b0e48c1969c111c75516eb3ddd44b3693ed17f30
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/impatience/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome/extensions/impatience/default.nix b/pkgs/desktops/gnome/extensions/impatience/default.nix
index a6e12f01109e..2467644fcd92 100644
--- a/pkgs/desktops/gnome/extensions/impatience/default.nix
+++ b/pkgs/desktops/gnome/extensions/impatience/default.nix
@@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [
       timbertson
       tiramiseb
+      hideyosh1
     ];
     homepage = "http://gfxmonk.net/dist/0install/gnome-shell-impatience.xml";
   };
