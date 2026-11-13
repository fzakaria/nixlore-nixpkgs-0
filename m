From: "Chris Hofstaedtler" <chris@hofstaedtler.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-fork: 2.57.1 -> 2.70.2
Date: Fri, 13 Nov 2026 17:52:52 +0000
Message-ID: <587782.patch.8b05765704ac@nixpkgs.nixlore.dev>
In-Reply-To: <587782@nixpkgs.nixlore.dev>
References: <587782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587782/commits/8b05765704ace06a0d9aa9af4b37d737159eacc3
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fork/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-fork/package.nix b/pkgs/by-name/gi/git-fork/package.nix
index e130c278cc4a..4d281008f212 100644
--- a/pkgs/by-name/gi/git-fork/package.nix
+++ b/pkgs/by-name/gi/git-fork/package.nix
@@ -8,10 +8,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "git-fork";
-  version = "2.57.1";
+  version = "2.70.2";
   src = fetchurl {
     url = "https://cdn.fork.dev/mac/Fork-${finalAttrs.version}.dmg";
-    hash = "sha256-hIrR655lCKBDkZS6cF7BD+WMvX13T9180rpAfUYc8YA=";
+    hash = "sha256-frIqJ6EfAX1bP/rEZQrB60cWK/hR/0PkQl6RMwMiJXE=";
   };
 
   sourceRoot = ".";
