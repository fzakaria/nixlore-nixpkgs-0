From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dos2unix: 7.5.5 -> 7.5.6
Date: Thu, 04 Jun 2026 19:23:33 +0000
Message-ID: <528086.patch.22d2f863b58d@nixpkgs.nixlore.dev>
In-Reply-To: <528086@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086/commits/22d2f863b58d6e4feca63a3f05c89dc7519bba0f
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://waterlander.net/dos2unix/doc/ChangeLog.txt
---
 pkgs/by-name/do/dos2unix/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index 67263e3061bb..9ffd2ff90f0f 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dos2unix";
-  version = "7.5.5";
+  version = "7.5.6";
 
   src = fetchurl {
-    url = "https://waterlan.home.xs4all.nl/dos2unix/dos2unix-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dfaSuEhMjCRXmi/9h98WuclCjtlUl+M5OiHRugaXrDM=";
+    url = "https://waterlander.net/dos2unix/files/dos2unix-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Y2UKy9DH+oYjQpvL+TqIjjNRocrQ9VbPQYdvVnPdfQs=";
   };
 
   outputs = [
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Convert text files with DOS or Mac line breaks to Unix line breaks and vice versa";
-    homepage = "https://waterlan.home.xs4all.nl/dos2unix.html";
-    changelog = "https://waterlan.home.xs4all.nl/dos2unix/ChangeLog.txt";
+    homepage = "https://waterlander.net/dos2unix/";
+    changelog = "https://waterlander.net/dos2unix/doc/ChangeLog.txt";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
       sandarukasa
