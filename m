From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: Update to 2.54.1
Date: Tue, 08 Dec 2026 14:50:26 +0000
Message-ID: <599368.patch.8fb7fc72879e@nixpkgs.nixlore.dev>
In-Reply-To: <599368@nixpkgs.nixlore.dev>
References: <599368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599368/commits/8fb7fc72879e87097ddd70a8b1f117823b0838bc
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
