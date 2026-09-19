From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stagit: 1.2 -> 1.3
Date: Sat, 19 Sep 2026 12:44:52 +0000
Message-ID: <564907.patch.c555dcede31b@nixpkgs.nixlore.dev>
In-Reply-To: <564907@nixpkgs.nixlore.dev>
References: <564907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564907/commits/c555dcede31b77015a2ebb96019e5a8329b3e355
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stagit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stagit/package.nix b/pkgs/by-name/st/stagit/package.nix
index 63fbb5451827..a7e4b2ab90fa 100644
--- a/pkgs/by-name/st/stagit/package.nix
+++ b/pkgs/by-name/st/stagit/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stagit";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchgit {
     url = "git://git.codemadness.org/stagit";
     rev = finalAttrs.version;
-    sha256 = "sha256-mVYR8THGGfaTsx3aaSbQBxExRo87K47SD+PU5cZ8z58=";
+    sha256 = "sha256-GPJs63ElNBJFn571ZKLiQ8pABr4jX/fj2t53wDS284o=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
