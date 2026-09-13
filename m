From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleonultragui: move icon to spec-compliant location
Date: Sun, 13 Sep 2026 20:36:23 +0000
Message-ID: <563005.patch.d22784364eac@nixpkgs.nixlore.dev>
In-Reply-To: <563005@nixpkgs.nixlore.dev>
References: <563005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563005/commits/d22784364eac525f9db6b0b5c86ce2938347c1b2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleonultragui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
index f5f34d959b93..9d2a46f56536 100644
--- a/pkgs/by-name/ch/chameleonultragui/package.nix
+++ b/pkgs/by-name/ch/chameleonultragui/package.nix
@@ -40,7 +40,7 @@ flutter335.buildFlutterApplication rec {
 
   postInstall = ''
     install -Dm0644 aur/chameleonultragui.desktop $out/share/applications/chameleonultragui.desktop
-    install -Dm0644 aur/chameleonultragui.png $out/share/pixmaps/chameleonultragui.png
+    install -Dm0644 aur/chameleonultragui.png $out/share/icons/chameleonultragui.png
     install -Dm0644 build/linux/*/release/shared/librecovery.so $out/app/chameleonultragui/lib
   '';
 
