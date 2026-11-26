From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] openscad-unstable: fix binary name
Date: Thu, 26 Nov 2026 19:48:18 +0000
Message-ID: <593792.patch.7472c3d684b4@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/7472c3d684b4afc588a880603ae97db7a536eabc
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 80d23aee17d7..521c22d7ae0d 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -159,7 +159,7 @@ clangStdenv.mkDerivation rec {
     mkdir $out/Applications
     mv $out/bin/*.app $out/Applications
     rm $out/bin/* || true
-    ln -s $out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD $out/bin/openscad-unstable
+    ln -s $out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD $out/bin/openscad
   '';
 
   nativeCheckInputs = [
