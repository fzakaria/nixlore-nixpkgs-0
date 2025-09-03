From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/53] fcgi: switch to oml license
Date: Wed, 03 Sep 2025 21:24:09 +0000
Message-ID: <439982.patch.0491690bd666@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/0491690bd666ddc872d3fc06f9613f1532051017
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcgi/package.nix b/pkgs/by-name/fc/fcgi/package.nix
index 602090e8eb76..3d9bb21863d1 100644
--- a/pkgs/by-name/fc/fcgi/package.nix
+++ b/pkgs/by-name/fc/fcgi/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Language independent, scalable, open extension to CGI";
     homepage = "https://fastcgi-archives.github.io/"; # Formerly http://www.fastcgi.com/
-    license = "FastCGI, see LICENSE.TERMS";
+    license = lib.licenses.oml;
     mainProgram = "cgi-fcgi";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ jtbx ];
