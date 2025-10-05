From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stats: 2.11.55 -> 2.11.56
Date: Sun, 05 Oct 2025 15:46:58 +0000
Message-ID: <448892.patch.acc0fbe816f4@nixpkgs.nixlore.dev>
In-Reply-To: <448892@nixpkgs.nixlore.dev>
References: <448892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448892/commits/acc0fbe816f4223bbf4e01d115e17ef2666c38ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exelban/stats/releases/tag/v2.11.56
Diff: https://github.com/exelban/stats/compare/v2.11.55...v2.11.56
(cherry picked from commit ce7a9902c3c9adea3572acbb46dbc142dfea32d4)
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index b396f1f9ee75..22c49081a31a 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.11.55";
+  version = "2.11.56";
 
   src = fetchurl {
     url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
-    hash = "sha256-akjQxThXcfEfY2EvSPMmLO8ZAHeG4iS83iu7LNBHguE=";
+    hash = "sha256-gSWxiPj0wHQFAkXIYEyYtsVTO5jU/k873YOtz7JUcJQ=";
   };
 
   sourceRoot = ".";
