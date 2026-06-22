From: "Will Laderer" <wtladerer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added symlink to elements.ini so VESTA can find it
Date: Mon, 22 Jun 2026 10:04:33 +0000
Message-ID: <534201.patch.b5c1177facf5@nixpkgs.nixlore.dev>
In-Reply-To: <534201@nixpkgs.nixlore.dev>
References: <534201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534201/commits/b5c1177facf5e8ecf7fa7c4b335c9efc70fd42a5
X-GitHub-Login: wladerer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesta-viewer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
index ebf984923f23..1f850288ae54 100644
--- a/pkgs/by-name/ve/vesta-viewer/package.nix
+++ b/pkgs/by-name/ve/vesta-viewer/package.nix
@@ -66,6 +66,7 @@ let
 
       mkdir -p $out/bin
       ln -s $out/lib/VESTA/VESTA{,-core,-gui} -t $out/bin
+      ln -s $out/lib/VESTA/elements.ini $out/bin/elements.ini
 
       mkdir -p $out/share/icons/hicolor/{128x128,256x256}/apps
       ln -s $out/lib/VESTA/img/logo.png $out/share/icons/hicolor/128x128/apps/VESTA.png
