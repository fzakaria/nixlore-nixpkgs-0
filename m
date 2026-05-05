From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/93] crimson: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:04 +0000
Message-ID: <516961.patch.28cde8e67c62@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/28cde8e67c62d7963feb22f6e4aa953fd497fdcd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crimson/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crimson/package.nix b/pkgs/by-name/cr/crimson/package.nix
index 4d4c4957ef88..1e8c30a9a797 100644
--- a/pkgs/by-name/cr/crimson/package.nix
+++ b/pkgs/by-name/cr/crimson/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [ installFonts ];
 
   postInstall = ''
-    install -m444 -Dt $out/share/doc/${pname}-${version} README.md
+    install -m444 -Dt $out/share/doc/crimson-${version} README.md
   '';
 
   meta = {
