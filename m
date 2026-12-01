From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-plistbuddy: 1.1.0 -> 1.1.1
Date: Tue, 01 Dec 2026 11:09:53 +0000
Message-ID: <596062.patch.9dc462b52857@nixpkgs.nixlore.dev>
In-Reply-To: <596062@nixpkgs.nixlore.dev>
References: <596062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596062/commits/9dc462b52857eb41dcc8945744465006a50e5335
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-plistbuddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-plistbuddy/package.nix b/pkgs/by-name/re/re-plistbuddy/package.nix
index d5c215dd00ab..1806aead421a 100644
--- a/pkgs/by-name/re/re-plistbuddy/package.nix
+++ b/pkgs/by-name/re/re-plistbuddy/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "re-plistbuddy";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "viraptor";
     repo = "re-plistbuddy";
     tag = version;
-    hash = "sha256-Iumrj0JLpdrS3cg3jAj/Wrbx7PthlCnTuRMYsYdywyw=";
+    hash = "sha256-14fTq2hN00zazLs7KdT0h5dXk3UTZj2LM7SMddPWmco=";
   };
 
-  cargoHash = "sha256-RyHM6CMxdhDJrg6mGt8jQCDLVjt0BiLYswelOHoellw=";
+  cargoHash = "sha256-y3hCyHhrJ+OrAinRLP9J75GNQMsG+CCfXsHVLcCa9Xg=";
 
   meta = {
     description = "Open reimplementation of Apple's PlistBuddy and plutil";
