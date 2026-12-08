From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.92.4 -> 1.92.6
Date: Tue, 08 Dec 2026 07:50:39 +0000
Message-ID: <599103.patch.abd2f49cc0fd@nixpkgs.nixlore.dev>
In-Reply-To: <599103@nixpkgs.nixlore.dev>
References: <599103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599103/commits/abd2f49cc0fd89d8747f01ee5b1d349e3cb81529
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.92.4...v1.92.6

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.92.6/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 5e9665390417..e3c60c1d57f1 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.92.4";
+  version = "1.92.6";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iFfRKydSB9eiz5sZyd5CdpFKAQbr646xI9W7SfRgUeA=";
+    hash = "sha256-0g/hEDgOiN8B4RbT47M0MA3OyNWvDoiF6Bb4yS7TOg0=";
   };
 
   vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
