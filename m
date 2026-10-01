From: "temidaradev" <temidaradev@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] kopuz: 0.10.0 -> 0.12.0
Date: Thu, 01 Oct 2026 20:38:52 +0000
Message-ID: <569167.patch.fa5b6c407310@nixpkgs.nixlore.dev>
In-Reply-To: <569167@nixpkgs.nixlore.dev>
References: <569167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569167/commits/fa5b6c407310e1066d4ca6b01f01130d3c1ea206
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 14f9cea17e32876247a51cd42ee0d831c5c44ea2)
---
 pkgs/by-name/ko/kopuz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
index 346c15987121..de247e4507e0 100644
--- a/pkgs/by-name/ko/kopuz/package.nix
+++ b/pkgs/by-name/ko/kopuz/package.nix
@@ -45,16 +45,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "kopuz";
-  version = "0.10.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "Kopuz-org";
     repo = "kopuz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Un2U9pfUfEHyx7x2zx7hRrAkqd/PbODCOZyb4EcC9o=";
+    hash = "sha256-JvnvZdMYg4nqW+SCQixreIRC7NFqgtI0xx24rb//txo=";
   };
 
-  cargoHash = "sha256-so8Q2Xx5XRQBB7RvD3muciPIUryW75AN5L98EnXJLMY=";
+  cargoHash = "sha256-gq5ZqkH2XZPpJImdFF97ro8uKtuwMbvNG49FQPL5y3w=";
 
   env = {
     RUSTY_V8_ARCHIVE = librustyV8;
