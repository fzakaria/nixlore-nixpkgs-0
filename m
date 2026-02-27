From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenmap: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 01:29:25 +0000
Message-ID: <494546.patch.7aab9b6bfb62@nixpkgs.nixlore.dev>
In-Reply-To: <494546@nixpkgs.nixlore.dev>
References: <494546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494546/commits/7aab9b6bfb622546bf5b62510e2f14bf65ce569f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenmap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
index 4167ae948408..cdd955ed9427 100644
--- a/pkgs/by-name/ze/zenmap/package.nix
+++ b/pkgs/by-name/ze/zenmap/package.nix
@@ -50,7 +50,7 @@ python3Packages.buildPythonApplication {
   '';
   postInstall = ''
     # Icons
-    install -Dm 644 "zenmapCore/data/pixmaps/zenmap.png" -t "$out/share/pixmaps/"
+    install -Dm 644 "zenmapCore/data/pixmaps/zenmap.png" -t "$out/share/icons/hicolor/256x256/apps"
     # Desktop-files for application
     install -Dm 644 "install_scripts/unix/zenmap.desktop" -t "$out/share/applications/"
     install -Dm 644 "install_scripts/unix/zenmap-root.desktop" -t "$out/share/applications/"
