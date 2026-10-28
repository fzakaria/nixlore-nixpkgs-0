From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelfmark: 1.4.0 -> 1.5.1
Date: Wed, 28 Oct 2026 00:22:16 +0000
Message-ID: <579860.patch.a9649efde08c@nixpkgs.nixlore.dev>
In-Reply-To: <579860@nixpkgs.nixlore.dev>
References: <579860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579860/commits/a9649efde08c0e02f2afa0b75d8f3ee9595bc284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 741fcf58f7d5..c8cec11fe707 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -39,13 +39,13 @@ let
     h2
   ];
 
-  version = "1.4.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-Q1fsrcF1TbBUvC8z4ofYuDvzcMTSiRVwzqqxz0LL9/g=";
+    hash = "sha256-bE2MSlBwi8OtUSVjAcWQuXCFFdJHB2zCFIK0Zm2jJ64=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
@@ -54,7 +54,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-    npmDepsHash = "sha256-nRCQhm++Ftpt0Xy5umouLjkRBWP97+3eixiRQ5NE6nI=";
+    npmDepsHash = "sha256-BoJemoTe1IKjb6rlczV8B6LDi1FIyxVDrntqrJcZi+o=";
 
     installPhase = ''
       runHook preInstall
