From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-c: 0.10.22 -> 0.10.26
Date: Tue, 20 Oct 2026 00:09:17 +0000
Message-ID: <576170.patch.a3b137e961c2@nixpkgs.nixlore.dev>
In-Reply-To: <576170@nixpkgs.nixlore.dev>
References: <576170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576170/commits/a3b137e961c2b2f73bbadfd42cfd38196749da61
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lu-zero/cargo-c/compare/v0.10.22...v0.10.26

Changelog: https://github.com/lu-zero/cargo-c/releases/tag/v0.10.26
---
 pkgs/by-name/ca/cargo-c/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-c/package.nix b/pkgs/by-name/ca/cargo-c/package.nix
index c2fb9c6eed79..08b6936d9974 100644
--- a/pkgs/by-name/ca/cargo-c/package.nix
+++ b/pkgs/by-name/ca/cargo-c/package.nix
@@ -14,21 +14,21 @@
 
 let
   # this version may need to be updated along with package version
-  cargoVersion = "0.96.0";
+  cargoVersion = "0.100.0";
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-c";
-  version = "0.10.22";
+  version = "0.10.26";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname;
     version = "${finalAttrs.version}+cargo-${cargoVersion}";
-    hash = "sha256-yqSrpBZUa0NmsPawYKKgywmbbG4zgguwfDF667s7zdo=";
+    hash = "sha256-rt7LegE5DEOF/BP7OCSkl8hcziUpz7dJr7kMNDwXw1c=";
   };
 
-  cargoHash = "sha256-yeJWZtkgCRB0ipyTslsGcJi9Fi/XoWziuv74exRhAIk=";
+  cargoHash = "sha256-j4PIJnPy04vEzTPTo2aD5xMKLUTeyXt13+YdZaqCm2E=";
 
   nativeBuildInputs = [
     pkg-config
