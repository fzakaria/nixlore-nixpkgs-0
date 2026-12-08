From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.3.4 -> 1.4.0
Date: Tue, 08 Dec 2026 19:57:12 +0000
Message-ID: <599552.patch.21a5af96df81@nixpkgs.nixlore.dev>
In-Reply-To: <599552@nixpkgs.nixlore.dev>
References: <599552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599552/commits/21a5af96df81eee9f3bfed5a7588a8ef4aed35a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index 08f902e34bfa..c69b511dd983 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.3.4",
+  version ? "1.4.0",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gJddarh3PEmi1/36BhrpWU51PR+JMHVNNQ1/C5ostVY=";
+    hash = "sha256-BjTENvkwRuS1SZmOmJOp9jIt1aAl+xsTBMkHivtqn3Q=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-yZNOvzwoh9hzzvItY5tZlhIRgQrFYMrHdt/brNeS+cU=";
+    hash = "sha256-mgoKYwjs0knidcUfV4GEe0DZsZvivh8O6+arwzmZqh8=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-vNw/0af+ciVa05amV2pl9ZiAV1Coeo/PZg29rjiYqc8=";
+    hash = "sha256-af5xqEjU+OkR35UaYrp9wlq6YnU5XY6/C2zINeL1i+c=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
