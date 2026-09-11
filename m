From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.69.6 -> 1.69.7
Date: Fri, 11 Sep 2026 07:57:41 +0000
Message-ID: <562200.patch.85da7e3e1dcb@nixpkgs.nixlore.dev>
In-Reply-To: <562200@nixpkgs.nixlore.dev>
References: <562200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562200/commits/85da7e3e1dcb99c85399c2d934cea4671eb7bed4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.69.6...v1.69.7

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.69.7/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 65668f986d17..ce9cb9ea1947 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.69.6";
+  version = "1.69.7";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HyV9/3nd/WW+kYq243wG/ByVjA01wDsi8IZ6LNdpKR8=";
+    hash = "sha256-5mZe5hZIMTHwPSuK3ZYIymETObMp9xQtmBWD9YM4Ceg=";
   };
 
   vendorHash = "sha256-0Io4otRsVndfpF+lV+siLDZLf6rsxsczngSYz3exmxM=";
