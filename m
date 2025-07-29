From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tui-journal: Remove openssl dependency
Date: Tue, 29 Jul 2025 11:44:28 +0000
Message-ID: <429326.patch.e559ef4c8d47@nixpkgs.nixlore.dev>
In-Reply-To: <429326@nixpkgs.nixlore.dev>
References: <429326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429326/commits/e559ef4c8d47b0eb321b059a4b5215dd17ffbe48
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit f463fe3071138d58c06a06e2cad38044d08acbea)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/tu/tui-journal/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tu/tui-journal/package.nix b/pkgs/by-name/tu/tui-journal/package.nix
index c2014418fbae..57b72915a3fc 100644
--- a/pkgs/by-name/tu/tui-journal/package.nix
+++ b/pkgs/by-name/tu/tui-journal/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   libgit2,
-  openssl,
   zlib,
 }:
 
@@ -27,7 +26,6 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libgit2
-    openssl
     zlib
   ];
 
