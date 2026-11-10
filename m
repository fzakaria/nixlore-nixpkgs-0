From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: 2.56.0 -> 2.56.1
Date: Tue, 10 Nov 2026 19:30:31 +0000
Message-ID: <586339.patch.e1bbd48f877b@nixpkgs.nixlore.dev>
In-Reply-To: <586339@nixpkgs.nixlore.dev>
References: <586339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586339/commits/e1bbd48f877b8517a500e2369b03eb689cee2865
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/git/git/blob/v2.56.1/Documentation/RelNotes/2.56.1.adoc
---
 pkgs/by-name/gi/git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index e4404ea00bb3..58839290c523 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -66,7 +66,7 @@ assert svnSupport -> perlSupport;
 assert withBreakingChanges -> rustSupport;
 
 let
-  version = "2.56.0";
+  version = "2.56.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
         }.tar.xz"
       else
         "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    hash = "sha256-JsVsKWs4wGlbJvqV9HXx0BcE0tOOc0ZcowsLL13HidM=";
+    hash = "sha256-8LC/iSZLm9LhxkA2PnUpZDmJ2nYoFgBHPFB0XNNKYH8=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";
