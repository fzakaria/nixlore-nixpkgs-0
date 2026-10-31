From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kew: 4.4.1 -> 4.4.2
Date: Sat, 31 Oct 2026 11:41:21 +0000
Message-ID: <581379.patch.c7eaf7efd022@nixpkgs.nixlore.dev>
In-Reply-To: <581379@nixpkgs.nixlore.dev>
References: <581379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581379/commits/c7eaf7efd0222655a0719e4ca01daa3622a1af2c
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/ravachol/kew/releases/tag/v4.4.2
Diff: https://codeberg.org/ravachol/kew/compare/v4.4.1...v4.4.2
---
 pkgs/by-name/ke/kew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index b058cb9e64c9..b4fd92f41dcd 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
-  version = "4.4.1";
+  version = "4.4.2";
 
   src = fetchFromGitHub {
     owner = "ravachol";
     repo = "kew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5N+/k6s4qjsnfaR7xLj73LkN9/KXDEthu7z3sV5bL8=";
+    hash = "sha256-R0tsBPmAotX19gV2EwIOA3UBh/To3w4YL25bkA2ptYo=";
   };
 
   postPatch = ''
