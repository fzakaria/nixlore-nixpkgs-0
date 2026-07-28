From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sweet-nova: fix version, use finalAttrs
Date: Tue, 28 Jul 2026 00:38:16 +0000
Message-ID: <546502.patch.fd9c13076180@nixpkgs.nixlore.dev>
In-Reply-To: <546502@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502/commits/fd9c130761806b4e8e7db86110522a75580238a4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweet-nova/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
index 17ef294c93a6..b42184b10e40 100644
--- a/pkgs/by-name/sw/sweet-nova/package.nix
+++ b/pkgs/by-name/sw/sweet-nova/package.nix
@@ -5,9 +5,9 @@
   stdenvNoCC,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sweet-nova";
-  version = "unstable-2023-09-30";
+  version = "0-unstable-2023-09-30";
 
   src = fetchFromGitHub {
     owner = "EliverLara";
@@ -49,4 +49,4 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.dr460nf1r3 ];
     platforms = lib.platforms.all;
   };
-}
+})
