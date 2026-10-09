From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servo: 0.6.0 -> 0.7.0
Date: Fri, 09 Oct 2026 07:02:45 +0000
Message-ID: <572032.patch.c1658a929ef6@nixpkgs.nixlore.dev>
In-Reply-To: <572032@nixpkgs.nixlore.dev>
References: <572032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572032/commits/c1658a929ef62b704ed760800f863649f91e128e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/servo/servo/releases/tag/v0.7.0
Diff: https://github.com/servo/servo/compare/v0.6.0...v0.7.0
---
 pkgs/by-name/se/servo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 907d8d3da0f3..9643c7266b00 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -69,13 +69,13 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "servo";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-inhpSzLQExTD5VT7hCzoycYMa2U4oZv8fz7NhZAlP2I=";
+    hash = "sha256-blDr9zZHHAGqK8Eoh0ixazeUDZKr2T1El7Y5k2axXcc=";
     # Breaks reproducibility depending on whether the picked commit
     # has other ref-names or not, which may change over time, i.e. with
     # "ref-names: HEAD -> main" as long this commit is the branch HEAD
@@ -85,7 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-hjea0ze+GO3i+x1HZxSpWfXc57kvVVjmTWl2ytQYxco=";
+  cargoHash = "sha256-3jUZNiESi9zYFQAbf1dYmHVgHNzmD2aY2CuS8K7SxEY=";
 
   postPatch = ''
     # The mozjs crates all use cbindgen with `cargo metadata` invocations,
