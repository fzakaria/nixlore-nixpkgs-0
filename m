From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lrcget: add missing sqlite system library
Date: Sun, 08 Nov 2026 23:45:55 +0000
Message-ID: <585183.patch.d9e6a46c7719@nixpkgs.nixlore.dev>
In-Reply-To: <585183@nixpkgs.nixlore.dev>
References: <585183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585183/commits/d9e6a46c7719269130144d45c9510283e6865023
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/lr/lrcget/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index 990cf6456fa4..c5c2e6ef74b0 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -16,6 +16,7 @@
 
   alsa-lib,
   openssl,
+  sqlite,
   webkitgtk_4_1,
 
   nix-update-script,
@@ -133,6 +134,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     alsa-lib
     openssl
+    sqlite
     webkitgtk_4_1
   ];
 
