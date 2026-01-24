From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] languagetool: fix src.url casing (make it reproducible)
Date: Sat, 24 Jan 2026 01:53:36 +0000
Message-ID: <483238.patch.5560f76e7e69@nixpkgs.nixlore.dev>
In-Reply-To: <483238@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238/commits/5560f76e7e6915a16d18563b0874fa430eeb07e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/languagetool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/languagetool/package.nix b/pkgs/by-name/la/languagetool/package.nix
index 77a82ed8187f..b97161cf4fe6 100644
--- a/pkgs/by-name/la/languagetool/package.nix
+++ b/pkgs/by-name/la/languagetool/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "6.6";
 
   src = fetchzip {
-    url = "https://www.languagetool.org/download/${pname}-${version}.zip";
+    url = "https://www.languagetool.org/download/LanguageTool-${version}.zip";
     sha256 = "sha256-BNiUIk5h38oEM4IliHdy8rNmZY0frQ1RaFeJ7HI5nOI=";
   };
   nativeBuildInputs = [ makeWrapper ];
