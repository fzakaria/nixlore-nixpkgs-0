From: "ymstnt" <ymstnt@ymstnt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hifile: fix blurry application icon
Date: Sat, 14 Nov 2026 10:26:26 +0000
Message-ID: <588058.patch.0beeec8297af@nixpkgs.nixlore.dev>
In-Reply-To: <588058@nixpkgs.nixlore.dev>
References: <588058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588058/commits/0beeec8297af05c09bdcaa98830f5d5b2d6b70e0
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index 07c694afd496..36f7bb65227b 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -24,7 +24,7 @@ appimageTools.wrapType2 {
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/HiFile.desktop $out/share/applications/HiFile.desktop
-    install -m 444 -D ${appimageContents}/HiFile.png $out/share/icons/hicolor/512x512/apps/HiFile.png
+    install -m 444 -D ${appimageContents}/HiFile.png $out/share/icons/hicolor/256x256/apps/HiFile.png
     substituteInPlace $out/share/applications/HiFile.desktop \
       --replace-fail 'Exec=HiFile' 'Exec=hifile'
     echo "StartupWMClass=app.hifile.www.HiFile" >> $out/share/applications/HiFile.desktop
