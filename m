From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/93] cfdg: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:42 +0000
Message-ID: <516961.patch.5f771180ed31@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/5f771180ed310fa78c466234b3edc99699a62a28
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfdg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfdg/package.nix b/pkgs/by-name/cf/cfdg/package.nix
index 461678ec5bae..24b68d15d4db 100644
--- a/pkgs/by-name/cf/cfdg/package.nix
+++ b/pkgs/by-name/cf/cfdg/package.nix
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp cfdg $out/bin/
 
-    mkdir -p $out/share/doc/${pname}-${version}
-    cp *.txt $out/share/doc/${pname}-${version}
+    mkdir -p $out/share/doc/cfdg-${version}
+    cp *.txt $out/share/doc/cfdg-${version}
 
     runHook postInstall
   '';
