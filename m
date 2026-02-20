From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openasar: use stdenvNoCC
Date: Fri, 20 Feb 2026 18:43:44 +0000
Message-ID: <492548.patch.fcf19c183687@nixpkgs.nixlore.dev>
In-Reply-To: <492548@nixpkgs.nixlore.dev>
References: <492548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492548/commits/fcf19c1836874dcbeaebd2e4db495ead63b8af27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 814feb202e8c2ac490b29531a5494748bd700f40)
---
 pkgs/by-name/op/openasar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 01513613237b..a65e2ae4b94e 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   unstableGitUpdater,
   nodejs,
@@ -12,7 +12,7 @@
   discord-development,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openasar";
   version = "0-unstable-2025-11-21";
 
