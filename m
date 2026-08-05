From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tiered-debug: 1.4.0 -> 1.5.1
Date: Wed, 05 Aug 2026 22:02:58 +0000
Message-ID: <549687.patch.1e892f9dfef6@nixpkgs.nixlore.dev>
In-Reply-To: <549687@nixpkgs.nixlore.dev>
References: <549687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549687/commits/1e892f9dfef65ce29061e1f2696906590fde71f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/untergeek/tiered-debug/compare/v1.4.0...v1.5.1

Changelog: https://github.com/untergeek/tiered-debug/releases/tag/v1.5.1
---
 pkgs/development/python-modules/tiered-debug/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tiered-debug/default.nix b/pkgs/development/python-modules/tiered-debug/default.nix
index 8a43026f5fcd..84554ab49520 100644
--- a/pkgs/development/python-modules/tiered-debug/default.nix
+++ b/pkgs/development/python-modules/tiered-debug/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tiered-debug";
-  version = "1.4.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "untergeek";
     repo = "tiered-debug";
     tag = "v${version}";
-    hash = "sha256-lGt2cnT5Pjb87msgnDawn2gg2VtWXwniHM1wTjHU/x4=";
+    hash = "sha256-PIqRReT+m5nlq9koD88XJMeUvUsRwrXCqZDTylZGgPg=";
   };
 
   build-system = [ hatchling ];
