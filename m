From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/42] bisq2: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:18:58 +0000
Message-ID: <522846.patch.55bf35e00e32@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/55bf35e00e32e47a07e0904a278733d252eb5a26
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index 4e20c8f99e03..6276055afedb 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     for n in 16 24 32 48 64 96 128 256; do
       size=$n"x"$n
-      magick convert opt/bisq2/lib/Bisq2.png -resize $size bisq2.png
+      magick opt/bisq2/lib/Bisq2.png -resize $size bisq2.png
       install -Dm644 -t $out/share/icons/hicolor/$size/apps bisq2.png
     done;
 
