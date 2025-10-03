From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tiered-debug: 1.3.0 -> 1.3.1
Date: Fri, 03 Oct 2025 23:12:26 +0000
Message-ID: <448375.patch.4f37bf5ca971@nixpkgs.nixlore.dev>
In-Reply-To: <448375@nixpkgs.nixlore.dev>
References: <448375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448375/commits/4f37bf5ca971cba5e8e28ae799e9dae7f0cb529b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/untergeek/tiered-debug/compare/v1.3.0...v1.3.1

Changelog: https://github.com/untergeek/tiered-debug/releases/tag/v1.3.1
---
 pkgs/development/python-modules/tiered-debug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
index 5a3bef576477..b274b116473e 100644
--- a/pkgs/development/python-modules/tiered-debug/default.nix
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tiered-debug";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "untergeek";
     repo = "tiered-debug";
     tag = "v${version}";
-    hash = "sha256-2mThiuJUX+N5qIOXpdFOuIa+kBGYzbZzCeaAfEz3Iy0=";
+    hash = "sha256-cvyqyyHAeRaCup4V2jbqT1Jx2/waQGtc+Sk3DJy5y8M=";
   };
 
   build-system = [ hatchling ];
