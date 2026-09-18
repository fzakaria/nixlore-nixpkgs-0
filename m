From: "Georgi Dimitrov" <georgijd92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] panvimdoc: 5.0.0 -> 6.0.0
Date: Fri, 18 Sep 2026 17:10:31 +0000
Message-ID: <564658.patch.2beab519cf40@nixpkgs.nixlore.dev>
In-Reply-To: <564658@nixpkgs.nixlore.dev>
References: <564658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564658/commits/2beab519cf40a1e9b6a376e7de2ba9c7a315fd00
X-GitHub-Login: geodimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kdheepak/panvimdoc/compare/v5.0.0...v6.0.0
---
 pkgs/by-name/pa/panvimdoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
index e07cc549d9f5..e0ef42fe67b4 100644
--- a/pkgs/by-name/pa/panvimdoc/package.nix
+++ b/pkgs/by-name/pa/panvimdoc/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "panvimdoc";
-  version = "5.0.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "kdheepak";
     repo = "panvimdoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O1Ufn9TEO6M8dbPa0nxArXdG3Vsi1Q+zA82kTi5wjks";
+    hash = "sha256-a0Yom5YW/3jENySjIrkupsPSssYFm8KX7sC93IALnQc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
