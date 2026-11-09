From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radicle-httpd: 0.30.0 -> 0.31.0
Date: Mon, 09 Nov 2026 13:39:41 +0000
Message-ID: <585468.patch.6cc2d598c481@nixpkgs.nixlore.dev>
In-Reply-To: <585468@nixpkgs.nixlore.dev>
References: <585468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585468/commits/6cc2d598c481cbf55e9bf5e3222dc5a9b11c1e39
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/explorer/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 16fe476bace4..dd72ffec6070 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -18,9 +18,9 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-httpd";
-  version = "0.30.0";
+  version = "0.31.0";
 
-  env.RADICLE_VERSION = finalAttrs.version;
+  env.RADICLE_HTTPD_VERSION = finalAttrs.version;
 
   src = fetchFromRadicle {
     # seed.radicle.dev currently doesn't update its canonical release tags correctly
@@ -34,10 +34,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "/explorer/Cargo.lock"
     ];
     rootDir = "explorer";
-    hash = "sha256-V0sTvJ1KLjmOQsmp3QdWX+e4O7t3BlEOi+J71rDrbBw=";
+    hash = "sha256-/H9fhYruAvDtxHm8ShNwGQIhi+cFFpVKwkh41qO+oFk=";
   };
 
-  cargoHash = "sha256-l2k6q7RtDChk9LDZngS+hh0srqNa6Z/KT2aOynmc9qs=";
+  cargoHash = "sha256-GDnQzjp4Ov5jvNGiGOO0pdJi2gcPQFlKIcs69xOLgmc=";
 
   nativeBuildInputs = [
     asciidoctor
