From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.91.0 -> 1.92.0
Date: Wed, 02 Dec 2026 09:24:49 +0000
Message-ID: <596516.patch.8a724d8e65a6@nixpkgs.nixlore.dev>
In-Reply-To: <596516@nixpkgs.nixlore.dev>
References: <596516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596516/commits/8a724d8e65a6c5d9d2d450270d284acc15596f04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.91.0...v1.92.0

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.92.0/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 601b0e9294d2..997b7e8980c7 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.91.0";
+  version = "1.92.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RmGRJRRuL3T9Hg8xQVgtwBIkA+RLNsOdMzulXCyX8eI=";
+    hash = "sha256-AgE3biEjFKW6RA/XLujN3+XkaBCQbB4qPcsOYzNbK8w=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
