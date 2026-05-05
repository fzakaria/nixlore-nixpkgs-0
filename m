From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/93] comic-relief: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:59 +0000
Message-ID: <516961.patch.3277a961cb86@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/3277a961cb86deffe4ae0e538e327e94d3ace253
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-relief/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comic-relief/package.nix b/pkgs/by-name/co/comic-relief/package.nix
index 1d36c8a80d61..09a8195818cb 100644
--- a/pkgs/by-name/co/comic-relief/package.nix
+++ b/pkgs/by-name/co/comic-relief/package.nix
@@ -18,11 +18,11 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/etc/fonts/conf.d
-    mkdir -p $out/share/doc/${pname}-${version}
+    mkdir -p $out/share/doc/comic-relief-${version}
     mkdir -p $out/share/fonts/truetype
     cp -v ${./comic-sans-ms-alias.conf}     $out/etc/fonts/conf.d/30-comic-sans-ms.conf
     cp *.ttf      -d $out/share/fonts/truetype
-    cp FONTLOG.txt -d $out/share/doc/${pname}-${version}
+    cp FONTLOG.txt -d $out/share/doc/comic-relief-${version}
 
     runHook postInstall
   '';
