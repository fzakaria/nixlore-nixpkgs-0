From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncompress: update homepage
Date: Sat, 13 Sep 2025 14:41:40 +0000
Message-ID: <442637.patch.f0dd13994c31@nixpkgs.nixlore.dev>
In-Reply-To: <442637@nixpkgs.nixlore.dev>
References: <442637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442637/commits/f0dd13994c31ccda62747f98b60bc402fb2f0e59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncompress/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncompress/package.nix b/pkgs/by-name/nc/ncompress/package.nix
index 4c7af6503565..b0177ddc441a 100644
--- a/pkgs/by-name/nc/ncompress/package.nix
+++ b/pkgs/by-name/nc/ncompress/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "http://ncompress.sourceforge.net/";
+    homepage = "https://vapier.github.io/ncompress/";
     license = licenses.publicDomain;
     description = "Fast, simple LZW file compressor";
     platforms = platforms.unix;
