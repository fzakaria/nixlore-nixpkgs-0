From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update pkgs/by-name/ru/rustrland/package.nix
Date: Wed, 13 Aug 2025 22:17:31 +0000
Message-ID: <433510.patch.7fc3de26240a@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/7fc3de26240ae9eaf5c22cc692314d3d3b692763
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/ru/rustrland/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index 65f0ff1bc063..b5a18ee82c54 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -1,5 +1,12 @@
-{ pkgs ? import <nixpkgs> {} }:
-pkgs.rustPlatform.buildRustPackage rec {
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustrland";
   version = "0.3.2";
 
