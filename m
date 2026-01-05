From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "_2ship2harkinian: enable fetchTags (#473002)"
Date: Mon, 05 Jan 2026 23:53:39 +0000
Message-ID: <477317.patch.ae97706a2c41@nixpkgs.nixlore.dev>
In-Reply-To: <477317@nixpkgs.nixlore.dev>
References: <477317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477317/commits/ae97706a2c41ac4741535ec7e636d4c3250b5939
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 89dde4daf51ff831ed565a98b6ed226b6569233d, reversing
changes made to 95ba41fa4fb5e1beac1fc1caa3e18ac36ec913e7.
---
 pkgs/by-name/_2/_2ship2harkinian/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/_2/_2ship2harkinian/package.nix b/pkgs/by-name/_2/_2ship2harkinian/package.nix
index a093187b1238..ee4ffc8d32ef 100644
--- a/pkgs/by-name/_2/_2ship2harkinian/package.nix
+++ b/pkgs/by-name/_2/_2ship2harkinian/package.nix
@@ -114,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-3TmgOhlcYpu5FYvn9xblmNxwYUVSLjyE4VKbddR6D9s=";
     fetchSubmodules = true;
-    fetchTags = true;
     deepClone = true;
     postFetch = ''
       cd $out
