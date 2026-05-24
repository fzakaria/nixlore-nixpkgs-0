From: "Laurent Le Houerou" <laurent@lehouerou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waves: 0.1.44 -> 0.1.45
Date: Sun, 24 May 2026 11:07:52 +0000
Message-ID: <523594.patch.35d0a84b8121@nixpkgs.nixlore.dev>
In-Reply-To: <523594@nixpkgs.nixlore.dev>
References: <523594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523594/commits/35d0a84b8121852c0355201caa083101a743d891
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/llehouerou/waves/compare/v0.1.44...v0.1.45

Changelog: https://github.com/llehouerou/waves/releases/tag/v0.1.45
---
 pkgs/by-name/wa/waves/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
index 1788bbb284be..b066aa43203c 100644
--- a/pkgs/by-name/wa/waves/package.nix
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "waves";
-  version = "0.1.44";
+  version = "0.1.45";
 
   src = fetchFromGitHub {
     owner = "llehouerou";
     repo = "waves";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uyTstoF3rhqMmhG5hwyyq1fGBa6mJjw3/NEjTIMYxi4=";
+    hash = "sha256-dIewVRPw4ZR9bG+z0v1Vim1Mhi+Buoy0pMzF5THNccU=";
   };
 
   vendorHash = "sha256-lps0OdY8KoILJh/roY78iC+bYHPeENioQoIsL6v/N0A=";
