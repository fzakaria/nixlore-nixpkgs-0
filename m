From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tiered-debug: 1.3.1 -> 1.4.0
Date: Wed, 08 Oct 2025 10:40:49 +0000
Message-ID: <449863.patch.f29309cfc3ec@nixpkgs.nixlore.dev>
In-Reply-To: <449863@nixpkgs.nixlore.dev>
References: <449863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449863/commits/f29309cfc3ecf0928ed1975f4858ecf785f7cf7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/untergeek/tiered-debug/compare/v1.3.1...v1.4.0

Changelog: https://github.com/untergeek/tiered-debug/releases/tag/v1.4.0
---
 pkgs/development/python-modules/tiered-debug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
index b274b116473e..8a43026f5fcd 100644
--- a/pkgs/development/python-modules/tiered-debug/default.nix
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tiered-debug";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "untergeek";
     repo = "tiered-debug";
     tag = "v${version}";
-    hash = "sha256-cvyqyyHAeRaCup4V2jbqT1Jx2/waQGtc+Sk3DJy5y8M=";
+    hash = "sha256-lGt2cnT5Pjb87msgnDawn2gg2VtWXwniHM1wTjHU/x4=";
   };
 
   build-system = [ hatchling ];
