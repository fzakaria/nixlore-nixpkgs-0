From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt: set license
Date: Tue, 05 May 2026 19:12:17 +0000
Message-ID: <516981.patch.a352e32786fb@nixpkgs.nixlore.dev>
In-Reply-To: <516981@nixpkgs.nixlore.dev>
References: <516981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516981/commits/a352e32786fb99922864944e1503e185a68a086c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/bestpractical/rt/blob/stable/COPYING
---
 pkgs/by-name/rt/rt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rt/rt/package.nix b/pkgs/by-name/rt/rt/package.nix
index 71e4ab7b5841..1acee7c45088 100644
--- a/pkgs/by-name/rt/rt/package.nix
+++ b/pkgs/by-name/rt/rt/package.nix
@@ -177,5 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Only;
   };
 })
