From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-chain: remove unused stdenv input
Date: Mon, 09 Nov 2026 19:03:54 +0000
Message-ID: <585644.patch.e51604573dbf@nixpkgs.nixlore.dev>
In-Reply-To: <585644@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644/commits/e51604573dbf21a43b0e0fe09934866030e9e8e3
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 45873d87c657..11effa8649b6 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -9,7 +9,6 @@
   git,
   bash,
   nix-update-script,
-  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
