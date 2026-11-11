From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.2 -> 1.84.3
Date: Wed, 11 Nov 2026 08:31:28 +0000
Message-ID: <586615.patch.344b566d7ca5@nixpkgs.nixlore.dev>
In-Reply-To: <586615@nixpkgs.nixlore.dev>
References: <586615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586615/commits/344b566d7ca54f6676543a0e0d94855f2dfb11a3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.2...v1.84.3

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.84.3/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 4adbdc5a75df..2f6804613d59 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.2";
+  version = "1.84.3";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cYay+ZwH2wmW4nQ/Dwf4pEHCpBcd7ALLKgN5DDPgQvg=";
+    hash = "sha256-MagnplwJxi2qTDXAKXtvI/XLbWfQf2bZMeG64h/VYGs=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
