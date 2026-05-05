From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/93] camingo-code: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:32 +0000
Message-ID: <516961.patch.c71ec8feb210@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/c71ec8feb210dcc34dde626da2b66873b3ef992f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camingo-code/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/camingo-code/package.nix b/pkgs/by-name/ca/camingo-code/package.nix
index 8218c79088d7..177a2f482697 100644
--- a/pkgs/by-name/ca/camingo-code/package.nix
+++ b/pkgs/by-name/ca/camingo-code/package.nix
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     install -Dm644 camingo-code/*.ttf -t $out/share/fonts/truetype
-    install -Dm644 camingo-code/*.txt -t $out/share/doc/${pname}-${version}
+    install -Dm644 camingo-code/*.txt -t $out/share/doc/camingo-code-${version}
 
     runHook postInstall
   '';
