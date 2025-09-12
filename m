From: =?utf-8?q?Oskar_Wickstr=C3=B6m?= <oskar@wickstrom.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: remove 'owickstrom' from maintainers
Date: Fri, 12 Sep 2025 20:52:16 +0000
Message-ID: <442472.patch.b4bd693c817e@nixpkgs.nixlore.dev>
In-Reply-To: <442472@nixpkgs.nixlore.dev>
References: <442472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442472/commits/b4bd693c817efb677658dbf3930281d621ed400d
X-GitHub-Login: owickstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 997d7c29327e..c5422673c020 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -82,7 +82,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       keegancsmith
-      owickstrom
     ];
     mainProgram = "amp";
   };
