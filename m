From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-macros: use stdenvNoCC
Date: Fri, 20 Feb 2026 09:46:14 +0000
Message-ID: <492416.patch.8b548b503f76@nixpkgs.nixlore.dev>
In-Reply-To: <492416@nixpkgs.nixlore.dev>
References: <492416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492416/commits/8b548b503f76daba457a7e97f73c72001e2e9cd6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/util-macros/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/util-macros/package.nix b/pkgs/by-name/ut/util-macros/package.nix
index ed69e3a5dc00..f8572d979deb 100644
--- a/pkgs/by-name/ut/util-macros/package.nix
+++ b/pkgs/by-name/ut/util-macros/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitLab,
   testers,
   gitUpdater,
   autoreconfHook,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "util-macros";
   version = "1.20.2";
 
