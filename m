From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ddrescue: reduce meta line spacing
Date: Sun, 08 Feb 2026 15:16:32 +0000
Message-ID: <488365.patch.a6d9e1faea3f@nixpkgs.nixlore.dev>
In-Reply-To: <488365@nixpkgs.nixlore.dev>
References: <488365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488365/commits/a6d9e1faea3fa0e3749ec3fc87c49512e3ad1cc6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddrescue/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/dd/ddrescue/package.nix b/pkgs/by-name/dd/ddrescue/package.nix
index 710b1bb6c386..20244f9ac3d2 100644
--- a/pkgs/by-name/dd/ddrescue/package.nix
+++ b/pkgs/by-name/dd/ddrescue/package.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "GNU ddrescue, a data recovery tool";
-
     longDescription = ''
       GNU ddrescue is a data recovery tool.  It copies data from one file
       or block device (hard disc, cdrom, etc) to another, trying hard to
@@ -44,11 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
       low.  Using the logfile, only the needed blocks are read from the
       second and successive copies.
     '';
-
     homepage = "https://www.gnu.org/software/ddrescue/ddrescue.html";
-
     license = lib.licenses.gpl3Plus;
-
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       fpletz
