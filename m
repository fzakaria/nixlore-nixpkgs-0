From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domination: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 12:05:17 +0000
Message-ID: <492740.patch.4f9ad5defd88@nixpkgs.nixlore.dev>
In-Reply-To: <492740@nixpkgs.nixlore.dev>
References: <492740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492740/commits/4f9ad5defd88771d10b994aeeabcd3dec75f0c01
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/domination/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/domination/package.nix b/pkgs/by-name/do/domination/package.nix
index b750748887e5..736ee6533a8a 100644
--- a/pkgs/by-name/do/domination/package.nix
+++ b/pkgs/by-name/do/domination/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
       --chdir "$out/share/domination" \
       --add-flags "-cp $out/share/domination/Domination.jar net.yura.domination.ui.swinggui.SwingGUIFrame"
 
-    install -Dm644 build/game/resources/icon.png $out/share/pixmaps/domination.png
+    install -Dm644 build/game/resources/icon.png $out/share/icons/hicolor/16x16/apps/domination.png
     runHook postInstall
   '';
 
