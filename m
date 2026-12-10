From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hhc: 0.5.0 -> 0.6.0
Date: Thu, 10 Dec 2026 13:49:41 +0000
Message-ID: <600355.patch.9bf6a845077f@nixpkgs.nixlore.dev>
In-Reply-To: <600355@nixpkgs.nixlore.dev>
References: <600355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600355/commits/9bf6a845077f75365d19b39811f2dd9fb18de552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inradii/hhc/compare/0.5.0...0.6.0

Changelog: https://github.com/inradii/hhc/releases/tag/0.6.0
---
 pkgs/by-name/hh/hhc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hh/hhc/package.nix b/pkgs/by-name/hh/hhc/package.nix
index 091ab37d9b79..23ccd35f3b1b 100644
--- a/pkgs/by-name/hh/hhc/package.nix
+++ b/pkgs/by-name/hh/hhc/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hhc";
-  version = "0.5.0";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "inradii";
     repo = "hhc";
     tag = finalAttrs.version;
-    hash = "sha256-ted56hXBCB8H5Plp3yr1/k/PnPYdv7lwor5M+QcTnpo=";
+    hash = "sha256-EbH4rW87KYPi20dr5vnwlUl0WNBF3qGs77eTpyhxhhg=";
   };
 
-  cargoHash = "sha256-aOk0n2VqiQObF7VOgBhA56lXpIa/tUaHWTYmXXO4xto=";
+  cargoHash = "sha256-/4DQeVUaXw15kSmgCgF2aej8z1pz60ruMHuE/efcEtg=";
 
   nativeBuildInputs = [ pkg-config ];
 
