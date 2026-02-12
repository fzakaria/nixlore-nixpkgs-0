From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.11.1 -> 1.11.2
Date: Thu, 12 Feb 2026 20:01:57 +0000
Message-ID: <489902.patch.c9475372c206@nixpkgs.nixlore.dev>
In-Reply-To: <489902@nixpkgs.nixlore.dev>
References: <489902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489902/commits/c9475372c206faaf0a21fe0cf073b7a169f22594
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix:
 - CVE-2026-24895 : https://github.com/php/frankenphp/security/advisories/GHSA-g966-83w7-6w38
 - CVE-2026-24894 : https://github.com/php/frankenphp/security/advisories/GHSA-r3xh-3r3w-47gp
 - https://github.com/php/frankenphp/security/advisories/GHSA-x9p2-77v6-6vhf
---
 pkgs/by-name/fr/frankenphp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index e6e2cecfe19e..15b6385d18e3 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,7 +30,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "frankenphp";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "php";
