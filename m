From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmp: add meta.changelog
Date: Fri, 31 Jul 2026 01:01:19 +0000
Message-ID: <547606.patch.565807799d11@nixpkgs.nixlore.dev>
In-Reply-To: <547606@nixpkgs.nixlore.dev>
References: <547606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547606/commits/565807799d11c78b6c2b967d3ff5dd5cfd3ea831
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xm/xmp/package.nix b/pkgs/by-name/xm/xmp/package.nix
index 3e67aa908baa..ed3afd8de515 100644
--- a/pkgs/by-name/xm/xmp/package.nix
+++ b/pkgs/by-name/xm/xmp/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Extended module player";
     homepage = "https://xmp.sourceforge.net/";
+    changelog = "https://github.com/libxmp/xmp-cli/blob/${src.rev}/Changelog";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     mainProgram = "xmp";
