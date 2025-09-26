From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iina: 1.4.0 -> 1.4.1
Date: Fri, 26 Sep 2025 11:27:49 +0000
Message-ID: <446321.patch.459758aca9e2@nixpkgs.nixlore.dev>
In-Reply-To: <446321@nixpkgs.nixlore.dev>
References: <446321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446321/commits/459758aca9e28ad3d3ed926670443a492bf45f88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iina/iina/releases/tag/v1.4.1
Diff: https://github.com/iina/iina/compare/v1.4.0...v1.4.1
(cherry picked from commit 146b5cfc87e0786b168fa2349a9406c1d71b86f9)
---
 pkgs/by-name/ii/iina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 5f52bc09b9fb..25c002a44172 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${finalAttrs.version}/IINA.v${finalAttrs.version}.dmg";
-    hash = "sha256-S5gHyI1dQcqmNfCkCDI649gKMwVHZpisLaRyYTakgbg=";
+    hash = "sha256-F3rUaeoSm+2VqCrFm1+1jQoGw1NC/KejfbohSogh+Eg=";
   };
 
   nativeBuildInputs = [ undmg ];
