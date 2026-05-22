From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] weka: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:00 +0000
Message-ID: <522846.patch.8547d283ec0d@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/8547d283ec0d989a899750c174b269480bb903c8
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weka/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
index bc400fc5b37c..f74353f5e324 100644
--- a/pkgs/by-name/we/weka/package.nix
+++ b/pkgs/by-name/we/weka/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
       mkdir -p $out/share/icons/hicolor/$size/apps
-      magick convert $out/share/weka/weka.gif -resize $size $out/share/icons/hicolor/$size/apps/weka.png
+      magick $out/share/weka/weka.gif -resize $size $out/share/icons/hicolor/$size/apps/weka.png
     done;
 
     runHook postInstall
