From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.http-sf: 1.3.0 -> 1.3.1
Date: Sat, 10 Oct 2026 07:58:49 +0000
Message-ID: <572379.patch.c2fd6e5f6d08@nixpkgs.nixlore.dev>
In-Reply-To: <572379@nixpkgs.nixlore.dev>
References: <572379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572379/commits/c2fd6e5f6d08b2237f26c11792fa6b1bc976d67f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mnot/http-sf/compare/v1.3.0...v1.3.1

Changelog: https://github.com/mnot/http-sf/releases/tag/v1.3.1
---
 pkgs/development/python-modules/http-sf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/http-sf/default.nix b/pkgs/development/python-modules/http-sf/default.nix
index 9248dd4d3ebc..fdb103cdfc62 100644
--- a/pkgs/development/python-modules/http-sf/default.nix
+++ b/pkgs/development/python-modules/http-sf/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "http-sf";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mnot";
     repo = "http-sf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqLYD/JIRvKl6ciVDfSWNAUhhSHhdw7UFnDyHiV5sZg=";
+    hash = "sha256-m9cmP7ikVDA72DAGtgn5E4WDP1BGmmKPrJbB7cYjBQo=";
   };
 
   build-system = [ setuptools ];
