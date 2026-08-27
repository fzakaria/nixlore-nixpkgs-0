From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefoxpwa-unwrapped: fix icon association to desktop file
Date: Thu, 27 Aug 2026 20:15:42 +0000
Message-ID: <557153.patch.65d39c118b9c@nixpkgs.nixlore.dev>
In-Reply-To: <557153@nixpkgs.nixlore.dev>
References: <557153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557153/commits/65d39c118b9c42590a0d4f65a744c34349efff64
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
index 310ca463bca5..92e803e14753 100644
--- a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage rec {
 
     # AppStream Metadata
     install -Dm644 packages/appstream/si.filips.FirefoxPWA.metainfo.xml $out/share/metainfo/si.filips.FirefoxPWA.metainfo.xml
-    install -Dm644 packages/appstream/si.filips.FirefoxPWA.svg $out/share/icons/hicolor/scalable/apps/si.filips.FirefoxPWA.svg
+    install -Dm644 packages/appstream/si.filips.FirefoxPWA.svg $out/share/icons/hicolor/scalable/apps/firefoxpwa.svg
 
     wrapProgram $out/bin/firefoxpwa \
       --prefix FFPWA_SYSDATA : "$out/share/firefoxpwa"
