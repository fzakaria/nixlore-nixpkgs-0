From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.56.1 -> 0.57.4
Date: Thu, 22 Oct 2026 13:51:23 +0000
Message-ID: <577393.patch.8ef486a781a1@nixpkgs.nixlore.dev>
In-Reply-To: <577393@nixpkgs.nixlore.dev>
References: <577393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577393/commits/8ef486a781a12a2b85cfd38d60dd0fa5b6d7d287
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc3066d2cfd9ffe3134301e06503f760f4b7e9ec)
---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 36ca3736ca46..7eb0d438d877 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.56.1";
+  version = "0.57.4";
 
   # Prefer repository rather than crate here
   #   - They have Cargo.lock in the repository
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-jvNI9GgRzVASaMYlQhCdhsK+4WdDEAgjBPaGpT/5ux4=";
+    hash = "sha256-x746fFULv8/Na9JXbpDWbXXqONyQhcg5wOMJ6ntt73Y=";
   };
 
-  cargoHash = "sha256-Z6IC/nQ3A0E8tFtldMnNuoWpLZwBz0lxRAF6L5vwfUo=";
+  cargoHash = "sha256-8H+znlW7tr59SLcQoh1cA6Bm38ouQ3JJQJffi7Kfj1w=";
 
   nativeBuildInputs = [ installShellFiles ];
 
