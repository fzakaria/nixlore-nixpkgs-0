From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.251 -> 1.8.252
Date: Mon, 23 Nov 2026 00:06:54 +0000
Message-ID: <591915.patch.cd231df5882f@nixpkgs.nixlore.dev>
In-Reply-To: <591915@nixpkgs.nixlore.dev>
References: <591915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591915/commits/cd231df5882f61db26cc77e2664c58b0f1c63d10
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freescout-help-desk/freescout/releases/tag/1.8.252

Fixes: GHSA-vj9c-fmjf-j8mg, GHSA-qf7m-8wm8-vg65, GHSA-jw5r-h8p3-m2cw,
GHSA-r58q-pvpq-f68j
---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 9ec084bccdf3..99c45502a047 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.251";
+  version = "1.8.252";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-10cQP5md6VkAD3PPAuANtHicSiz6adWT0juIZYPUS50=";
+    hash = "sha256-S5wGmH5maenkVl5YqTJUTLvluf/1EyQ65ThLZ3aihPA=";
   };
 
   patches = [
