From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speech-tools: switch from `sha256` to `hash`
Date: Wed, 02 Dec 2026 17:40:43 +0000
Message-ID: <596722.patch.176cdb00e032@nixpkgs.nixlore.dev>
In-Reply-To: <596722@nixpkgs.nixlore.dev>
References: <596722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596722/commits/176cdb00e032c18a1d3a59d97479eca60bb558f8
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speech-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speech-tools/package.nix b/pkgs/by-name/sp/speech-tools/package.nix
index 9a2a53fa067d..3a1e970e0a28 100644
--- a/pkgs/by-name/sp/speech-tools/package.nix
+++ b/pkgs/by-name/sp/speech-tools/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://www.festvox.org/packed/festival/${lib.versions.majorMinor finalAttrs.version}/speech_tools-${finalAttrs.version}-release.tar.gz";
-    sha256 = "1k2xh13miyv48gh06rgsq2vj25xwj7z6vwq9ilsn8i7ig3nrgzg4";
+    hash = "sha256-5P2X7XjxRGQ1jQnzbf6RvBcht8D6ZQPgQ2T7WEeAXcw=";
   };
 
   patches = [
