From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] bam: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:56 +0000
Message-ID: <570393.patch.3b2da98542e0@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/3b2da98542e0d6112a2e1ef18a8046eaa7440a62
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bam/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index d704f8e5fa0d..0d186e64ccf1 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  lua5_3,
   python3,
 }:
 
@@ -18,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    lua5_3
     python3
   ];
 
