From: =?utf-8?q?Max_Str=C3=BCbing?= <mxstrbng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotenv-linter: 3.3.0 -> 4.0.0
Date: Fri, 21 Nov 2025 08:20:39 +0000
Message-ID: <463683.patch.d0f66364cec0@nixpkgs.nixlore.dev>
In-Reply-To: <463683@nixpkgs.nixlore.dev>
References: <463683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463683/commits/d0f66364cec0ae77b757b5d66e23cf8e4217b904
X-GitHub-Login: mstruebing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotenv-linter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dotenv-linter/package.nix b/pkgs/by-name/do/dotenv-linter/package.nix
index f45187e59121..49a261a6fcee 100644
--- a/pkgs/by-name/do/dotenv-linter/package.nix
+++ b/pkgs/by-name/do/dotenv-linter/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "dotenv-linter";
-  version = "3.3.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "dotenv-linter";
     repo = "dotenv-linter";
     rev = "v${version}";
-    sha256 = "sha256-HCP1OUWm/17e73TbinmDxYUi18/KXxppstyUSixjlSo=";
+    sha256 = "sha256-H4a/JM2CFrELmP4w4vrFxbvmvdTQk8k7g3QjQKm++Uk=";
   };
 
-  cargoHash = "sha256-lBHqvwZrnkSfmMXBmnhovbDn+pf5iLJepJjO/FKT1wY=";
+  cargoHash = "sha256-11u3a4W3vrGJQXjSMcDAS5D9mqG+XJ0L5FYmqqH/McM=";
 
   meta = with lib; {
     description = "Lightning-fast linter for .env files. Written in Rust";
