From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iina: 1.3.5 -> 1.4.0
Date: Tue, 16 Sep 2025 10:17:20 +0000
Message-ID: <443389.patch.cc86a59d0702@nixpkgs.nixlore.dev>
In-Reply-To: <443389@nixpkgs.nixlore.dev>
References: <443389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443389/commits/cc86a59d0702914aea893eff1b1597a4666ca0d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/iina/iina/compare/v1.3.5...v1.4.0
Diff: https://github.com/iina/iina/compare/v1.3.5...v1.4.0
(cherry picked from commit f6f862c70072fbac565633c407809d9739d5f934)
---
 pkgs/by-name/ii/iina/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 982cd67746db..5f52bc09b9fb 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "iina";
-  version = "1.3.5";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "https://github.com/iina/iina/releases/download/v${finalAttrs.version}/IINA.v${finalAttrs.version}.dmg";
-    hash = "sha256-O4uRmfQaGMKqizDlgk0MnazMHVkXaDLqZQ9TP8vcajg=";
+    hash = "sha256-S5gHyI1dQcqmNfCkCDI649gKMwVHZpisLaRyYTakgbg=";
   };
 
   nativeBuildInputs = [ undmg ];
