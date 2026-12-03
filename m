From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luanti: 5.18.0 -> 5.18.1
Date: Thu, 03 Dec 2026 08:05:04 +0000
Message-ID: <596956.patch.9d08c2be3ed1@nixpkgs.nixlore.dev>
In-Reply-To: <596956@nixpkgs.nixlore.dev>
References: <596956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596956/commits/9d08c2be3ed1f364472f46774b0274b6adb0adf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luanti-org/luanti/compare/5.18.0...5.18.1
(cherry picked from commit 058c470a2cdc585d1370b359adcb62668256fa41)
---
 pkgs/by-name/lu/luanti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index f31cf2d9a9f2..c61cd99620d5 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -42,13 +42,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luanti";
-  version = "5.18.0";
+  version = "5.18.1";
 
   src = fetchFromGitHub {
     owner = "luanti-org";
     repo = "luanti";
     tag = finalAttrs.version;
-    hash = "sha256-39N8CiAh8d6nmQdEaf+P8kDaasxUJFvpJfDKItQL9uw=";
+    hash = "sha256-ZcgwdzjkpazanUee82edrrs58P9+yquxRaqxfLiSnpY=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
