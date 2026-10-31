From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: 1.5.0 -> 1.5.1
Date: Sat, 31 Oct 2026 00:57:46 +0000
Message-ID: <581213.patch.4f848be58485@nixpkgs.nixlore.dev>
In-Reply-To: <581213@nixpkgs.nixlore.dev>
References: <581213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581213/commits/4f848be5848551cfbd4a9c04d73a6295d21f4c95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index 78f5129adaba..29d31c4e3bad 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -38,7 +38,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustdesk";
-  version = "1.5.0";
+  version = "1.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=";
+    hash = "sha256-39gvQ2mbUHlDHRAouBDLSrUEHuJOkgjFZ681pdnSbXI=";
   };
 
-  cargoHash = "sha256-Ym4USlB1NJO0bm0cr2l/yZhoUBfxtd2uTkkjrR7iD3o=";
+  cargoHash = "sha256-9isCpqoJUL+M3/GhT+JmKX1VH2vJ0CwiYanMGfcZsro=";
 
   patches = [
     ./make-build-reproducible.patch
