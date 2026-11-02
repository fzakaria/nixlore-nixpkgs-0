From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mainsail: remove pinned nodejs version
Date: Mon, 02 Nov 2026 00:10:03 +0000
Message-ID: <582017.patch.d4d0abab7b59@nixpkgs.nixlore.dev>
In-Reply-To: <582017@nixpkgs.nixlore.dev>
References: <582017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582017/commits/d4d0abab7b597dce9b637ec7bed7addc834ab2af
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mainsail/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ma/mainsail/package.nix b/pkgs/by-name/ma/mainsail/package.nix
index 5d995e4d4ef0..975ead5d8cc0 100644
--- a/pkgs/by-name/ma/mainsail/package.nix
+++ b/pkgs/by-name/ma/mainsail/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -18,8 +17,6 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-fQnAVwBME4oJ15sOmZAr4qwxSpA5qqr8zJxEsVVGwSg=";
 
-  nodejs = nodejs_22;
-
   # Prevent Cypress binary download.
   env.CYPRESS_INSTALL_BINARY = 0;
 
