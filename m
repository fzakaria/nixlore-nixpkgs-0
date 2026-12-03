From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.92.0 -> 1.92.4
Date: Thu, 03 Dec 2026 08:13:20 +0000
Message-ID: <596966.patch.6ba603363bd2@nixpkgs.nixlore.dev>
In-Reply-To: <596966@nixpkgs.nixlore.dev>
References: <596966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596966/commits/6ba603363bd28f7c19549f5355b36dc7326557cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.92.0...v1.92.4

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.92.4/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 997b7e8980c7..5e9665390417 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.92.0";
+  version = "1.92.4";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AgE3biEjFKW6RA/XLujN3+XkaBCQbB4qPcsOYzNbK8w=";
+    hash = "sha256-iFfRKydSB9eiz5sZyd5CdpFKAQbr646xI9W7SfRgUeA=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
