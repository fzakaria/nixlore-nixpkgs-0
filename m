From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] fixedsys-excelsior: fix homepage
Date: Fri, 25 Sep 2026 22:34:10 +0000
Message-ID: <566991.patch.40aa9479574e@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/40aa9479574ece6c611840b487c169d389b2fbb7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fixedsys-excelsior/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fixedsys-excelsior/package.nix b/pkgs/by-name/fi/fixedsys-excelsior/package.nix
index f0d4154b98fd..1549d1b19a9b 100644
--- a/pkgs/by-name/fi/fixedsys-excelsior/package.nix
+++ b/pkgs/by-name/fi/fixedsys-excelsior/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://www.fixedsysexcelsior.com/";
+    homepage = "https://github.com/chrissimpkins/codeface";
     description = "Pan-unicode version of Fixedsys, a classic DOS font";
     platforms = lib.platforms.all;
     license = lib.licenses.publicDomain;
