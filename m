From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vcv-rack: fix missing translations
Date: Wed, 20 May 2026 17:58:39 +0000
Message-ID: <522317.patch.01c12cc0443d@nixpkgs.nixlore.dev>
In-Reply-To: <522317@nixpkgs.nixlore.dev>
References: <522317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522317/commits/01c12cc0443dd411f430baf76aebb8594094f6ea
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tranlations were missing from the build, which resulted in the UI
not showing any text at all
---
 pkgs/by-name/vc/vcv-rack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index d7dcbe4c22ca..a30c5ddb7968 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -306,7 +306,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -D -m755 -t $out/lib libRack.so
 
     mkdir -p $out/share/vcv-rack
-    cp -r res cacert.pem Core.json template.vcv LICENSE-GPLv3.txt $out/share/vcv-rack
+    cp -r res translations cacert.pem Core.json template.vcv LICENSE-GPLv3.txt $out/share/vcv-rack
     cp -r plugins/Fundamental/dist/Fundamental-*.vcvplugin $out/share/vcv-rack/Fundamental.vcvplugin
 
     # Extract pngs from the Apple icon image and create
