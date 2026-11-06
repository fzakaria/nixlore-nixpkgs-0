From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.0 -> 1.84.2
Date: Fri, 06 Nov 2026 08:13:28 +0000
Message-ID: <583914.patch.76c45278c83d@nixpkgs.nixlore.dev>
In-Reply-To: <583914@nixpkgs.nixlore.dev>
References: <583914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583914/commits/76c45278c83dd2b621ee42d1d2e8b34e05e70383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.0...v1.84.2

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.84.2/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 4a6448838776..4adbdc5a75df 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.0";
+  version = "1.84.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sW8xlH/UV/ssGFoiVHsH0ruUWgWN9S/EcSwOtM5z0Ms=";
+    hash = "sha256-cYay+ZwH2wmW4nQ/Dwf4pEHCpBcd7ALLKgN5DDPgQvg=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
