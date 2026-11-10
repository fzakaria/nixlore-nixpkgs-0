From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.54.0 -> 2.54.1
Date: Tue, 10 Nov 2026 21:57:57 +0000
Message-ID: <586429.patch.c18cb505b29b@nixpkgs.nixlore.dev>
In-Reply-To: <586429@nixpkgs.nixlore.dev>
References: <586429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586429/commits/c18cb505b29bdf1ba1a00a115de10be02020e659
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/git/git/blob/v2.54.1/Documentation/RelNotes/2.54.1.adoc

Not-cherry-picked-because: unstable has advanced to Git 2.56
---
 pkgs/by-name/gi/git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 75a1dd0a6345..357b87d98eef 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -62,7 +62,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.54.0";
+  version = "2.54.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-9okWI2TBDeee+Jqo2/SHMesFfjTtu9IKylEM4BVGgaM=";
+    hash = "sha256-ypiOua99h3AznffNw4EG/sgkRmT/iGhAdny5vj7w4Ww=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
