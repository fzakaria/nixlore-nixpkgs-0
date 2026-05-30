From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: drop doronbehar from maintainers
Date: Sat, 30 May 2026 20:49:33 +0000
Message-ID: <526122.patch.4af9872e737d@nixpkgs.nixlore.dev>
In-Reply-To: <526122@nixpkgs.nixlore.dev>
References: <526122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526122/commits/4af9872e737d9bad8baa74f73740b057cf32d968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fully using Nix to deploy embedded systems now.
---
 pkgs/by-name/ba/balena-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 1f85160412f3..497df9719dc9 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -71,7 +71,6 @@ buildNpmPackage' rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       kalebpace
-      doronbehar
     ];
     mainProgram = "balena";
   };
