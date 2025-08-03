From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] abbaye-des-morts: drop `preInstall`
Date: Sun, 03 Aug 2025 14:18:37 +0000
Message-ID: <430653.patch.acca62bcd114@nixpkgs.nixlore.dev>
In-Reply-To: <430653@nixpkgs.nixlore.dev>
References: <430653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430653/commits/acca62bcd114fabdb2a602e17f89f4570ce97ad7
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already handled by Makefile
---
 pkgs/by-name/ab/abbaye-des-morts/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ab/abbaye-des-morts/package.nix b/pkgs/by-name/ab/abbaye-des-morts/package.nix
index 6a20fc2ff4eb..b4931863c872 100644
--- a/pkgs/by-name/ab/abbaye-des-morts/package.nix
+++ b/pkgs/by-name/ab/abbaye-des-morts/package.nix
@@ -34,11 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace -fpredictive-commoning ""
   '';
 
-  preInstall = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/applications
-  '';
-
   meta = {
     homepage = "https://locomalito.com/abbaye_des_morts.php";
     description = "Retro arcade video game";
