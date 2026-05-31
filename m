From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ladybird: add maintainer schembriaiden
Date: Sun, 31 May 2026 14:41:45 +0000
Message-ID: <526377.patch.c4d38474d3de@nixpkgs.nixlore.dev>
In-Reply-To: <526377@nixpkgs.nixlore.dev>
References: <526377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526377/commits/c4d38474d3dee9cd04007a0b1c53758bca71acc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ac6e68eb0d375e544f55d261c7b2072919b289c)
---
 pkgs/by-name/la/ladybird/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 8c74b38a637f..f31731a18c96 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -179,6 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       fgaz
       jk
+      schembriaiden
     ];
     platforms = [
       "x86_64-linux"
