From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] wgetpaste: switch license to mit
Date: Wed, 27 Aug 2025 21:37:13 +0000
Message-ID: <437682.patch.747d0aee49e8@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/747d0aee49e86a185b2e46db6ac72405d2e9aad3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zlin/wgetpaste/blob/master/LICENSE
---
 pkgs/by-name/wg/wgetpaste/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wg/wgetpaste/package.nix b/pkgs/by-name/wg/wgetpaste/package.nix
index 0a2b34490864..23841e256e4e 100644
--- a/pkgs/by-name/wg/wgetpaste/package.nix
+++ b/pkgs/by-name/wg/wgetpaste/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "Command-line interface to various pastebins";
     mainProgram = "wgetpaste";
     homepage = "https://github.com/zlin/wgetpaste";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       qknight
     ];
