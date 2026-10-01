From: "Zhanibek Adilbekov" <zhanibek.adilbekov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgres-language-server: 0.25.2 -> 0.26.0
Date: Thu, 01 Oct 2026 22:57:47 +0000
Message-ID: <569218.patch.327e92554a04@nixpkgs.nixlore.dev>
In-Reply-To: <569218@nixpkgs.nixlore.dev>
References: <569218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569218/commits/327e92554a042fcdcf94545a33631bb764172334
X-GitHub-Login: liljaylj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgres-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
index 1ba9716258be..82040a13ba7a 100644
--- a/pkgs/by-name/po/postgres-language-server/package.nix
+++ b/pkgs/by-name/po/postgres-language-server/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "postgres-language-server";
-  version = "0.25.2";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "supabase-community";
     repo = "postgres-language-server";
     tag = finalAttrs.version;
-    hash = "sha256-NX0OVeMjT3Fan6uN9A/UFx+VBauUYC3mxlG8V2RtGjM=";
+    hash = "sha256-i8wt9AYxEhqFAiayM4VSYPuAgjsYKG4D9FwEkTEC2fo=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-RqR/A9ket9kSqCDZTm0bNtRLybJGXDpgPv9Rzhw0JxM=";
+  cargoHash = "sha256-E5bwaSQzGpK3tMPMkxp+Qp0KBmQmS4Ym6QKNF4xW/WA=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
