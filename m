From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffpdf: move icon to spec-compliant location
Date: Sat, 31 Jan 2026 22:35:43 +0000
Message-ID: <485756.patch.dfd7f739521f@nixpkgs.nixlore.dev>
In-Reply-To: <485756@nixpkgs.nixlore.dev>
References: <485756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485756/commits/dfd7f739521f9322fd86722788c834c0fbdca40c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diffpdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
index 7700edcb4f93..714326939ec1 100644
--- a/pkgs/applications/misc/diffpdf/default.nix
+++ b/pkgs/applications/misc/diffpdf/default.nix
@@ -57,7 +57,7 @@ mkDerivation rec {
         install -dpm755 $out/share/doc/${pname}-${version} $out/share/licenses/${pname}-${version} $out/share/icons $out/share/pixmaps $out/share/applications
         install -Dpm644 CHANGES README help.html $out/share/doc/${pname}-${version}/
         install -Dpm644 gpl-2.0.txt $out/share/licenses/${pname}-${version}/
-        install -Dpm644 images/icon.png $out/share/pixmaps/diffpdf.png
+        install -Dpm644 images/icon.png $out/share/icons/hicolor/64x64/apps/diffpdf.png
 
         cat > $out/share/applications/diffpdf.desktop <<EOF
         [Desktop Entry]
