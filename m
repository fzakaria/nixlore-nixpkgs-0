From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: bump oldest supported nix version to 2_28
Date: Thu, 14 Aug 2025 08:46:43 +0000
Message-ID: <433599.patch.1a89f3c5bbd3@nixpkgs.nixlore.dev>
In-Reply-To: <433599@nixpkgs.nixlore.dev>
References: <433599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433599/commits/1a89f3c5bbd382ae2d216765bc3dfa9c338c97d3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to get rid of nix 2.24 piece-by-piece
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 371d32af592f..b75960263e2d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -113,9 +113,9 @@ python3Packages.buildPythonApplication rec {
         with_nix_stable = nixos-rebuild-ng.override {
           nix = nixVersions.stable;
         };
-        with_nix_2_24 = nixos-rebuild-ng.override {
+        with_nix_2_28 = nixos-rebuild-ng.override {
           # oldest supported version in nixpkgs
-          nix = nixVersions.nix_2_24;
+          nix = nixVersions.nix_2_28;
         };
         with_lix_latest = nixos-rebuild-ng.override {
           nix = lixPackageSets.latest.lix;
