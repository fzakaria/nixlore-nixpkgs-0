From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo-rs: 0.2.13 -> 0.2.14
Date: Tue, 23 Jun 2026 14:23:59 +0000
Message-ID: <534607.patch.444745b86539@nixpkgs.nixlore.dev>
In-Reply-To: <534607@nixpkgs.nixlore.dev>
References: <534607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534607/commits/444745b8653977f368957cc64cb2c6183c2d6cb8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/trifectatechfoundation/sudo-rs/releases/tag/v0.2.14
Diff:
https://github.com/trifectatechfoundation/sudo-rs/compare/v0.2.13...v0.2.14
(cherry picked from commit 054850f25e03120c82fd0a5dc02eb8de8dbd7617)
---
 pkgs/by-name/su/sudo-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index bd6091072ff4..7137995e7ece 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sudo-rs";
-  version = "0.2.13";
+  version = "0.2.14";
 
   src = fetchFromGitHub {
     owner = "trifectatechfoundation";
     repo = "sudo-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T9QkdpNq7YTR2df1M+lIt+iocVzrFv1yUwq0wgBRHaA=";
+    hash = "sha256-ym+Kc/J6ssE0j67aRguig6EjBT6W24WmGTounVJBhX0=";
   };
 
-  cargoHash = "sha256-yfML0XO2/Xug0IhbzX1P7PL1YspxWR1FJYP5VtqZzRA=";
+  cargoHash = "sha256-wuvMo17kh3T4tFnbh557QPDyw997YKXssYspUsHFTU0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
