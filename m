From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/93] cozy-drive: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:03 +0000
Message-ID: <516961.patch.6b7a0f272584@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/6b7a0f272584e0e3a14f5afa05370a5e4785dd10
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozy-drive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cozy-drive/package.nix b/pkgs/by-name/co/cozy-drive/package.nix
index 5a52e741b8f6..16e1516b13f4 100644
--- a/pkgs/by-name/co/cozy-drive/package.nix
+++ b/pkgs/by-name/co/cozy-drive/package.nix
@@ -20,7 +20,7 @@ appimageTools.wrapType2 {
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/cozydrive.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/cozydrive.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+      --replace 'Exec=AppRun' 'Exec=cozydrive'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
