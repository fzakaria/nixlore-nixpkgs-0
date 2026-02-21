From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 12:21:33 +0000
Message-ID: <492748.patch.ddc1dd04b215@nixpkgs.nixlore.dev>
In-Reply-To: <492748@nixpkgs.nixlore.dev>
References: <492748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492748/commits/ddc1dd04b2153c7e9c4bd8c14c18c1687cbd7be1
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 13a9da94e9c6..1f0b6fe9d5c0 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -84,8 +84,8 @@ flutter332.buildFlutterApplication rec {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/pixmaps
-    ln -s $out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png $out/share/pixmaps/enteauth.png
+    mkdir -p $out/share/icons/hicolor/1024x1024/apps
+    ln -s $out/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png $out/share/icons/hicolor/1024x1024/apps/enteauth.png
 
     install -Dm444 linux/packaging/enteauth.appdata.xml $out/share/metainfo/${desktopId}.metainfo.xml
     substituteInPlace $out/share/metainfo/${desktopId}.metainfo.xml \
