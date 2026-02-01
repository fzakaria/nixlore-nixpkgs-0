From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nn: use clangStdenv, bump to 2.0.10-unstable-2025-11-20
Date: Sun, 01 Feb 2026 14:20:19 +0000
Message-ID: <485943.patch.755c6739a2ad@nixpkgs.nixlore.dev>
In-Reply-To: <485943@nixpkgs.nixlore.dev>
References: <485943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485943/commits/755c6739a2adffae32cbec341c71f83cd02ffec4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
index 792890e5c422..c134a5c0a0e4 100644
--- a/pkgs/by-name/nn/nn/package.nix
+++ b/pkgs/by-name/nn/nn/package.nix
@@ -1,12 +1,12 @@
 {
-  stdenv,
+  clangStdenv,
   lib,
   fetchFromGitHub,
   unstableGitUpdater,
 }:
-stdenv.mkDerivation (finalAttrs: {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "nn";
-  version = "2.0.8-unstable-2024-04-08";
+  version = "2.0.10-unstable-2025-11-20";
 
   src = fetchFromGitHub {
     owner = "sakov";
