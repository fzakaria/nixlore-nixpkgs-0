From: "Guilherme" <guilherme.prokisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] see-cat: drop unused pkg-config
Date: Thu, 12 Mar 2026 20:33:59 +0000
Message-ID: <499367.patch.e515efb137aa@nixpkgs.nixlore.dev>
In-Reply-To: <499367@nixpkgs.nixlore.dev>
References: <499367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499367/commits/e515efb137aa56d459dcb13850754c7223edec47
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/see-cat/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
index 7f93467821c5..313acfe71c04 100644
--- a/pkgs/by-name/se/see-cat/package.nix
+++ b/pkgs/by-name/se/see-cat/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  pkg-config,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "see-cat";
@@ -17,10 +16,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gADA6Ioxz8YM/SRYsT+43bKNS2Ov1XtTElDr7vx8T14=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
   meta = {
     description = "Cute cat(1) for the terminal";
     longDescription = ''
