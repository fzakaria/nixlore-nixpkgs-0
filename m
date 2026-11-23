From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] home-assistant-custom-lovelace-modules.easy-floorplan: 3.2.0 -> 3.3.0
Date: Mon, 23 Nov 2026 23:07:53 +0000
Message-ID: <592317.patch.5ff03ab91f59@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/5ff03ab91f5911e80e489bd61e9caa55e62702a7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nicosandller/easy-floorplan/compare/v3.2.0...v3.3.0

Changelog: https://github.com/nicosandller/easy-floorplan/blob/v3.3.0/CHANGELOG.md
---
 .../custom-lovelace-modules/easy-floorplan/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
index c09397dbabec..80c965827ea6 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/easy-floorplan/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "easy-floorplan";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "nicosandller";
     repo = "easy-floorplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rx7FiIufLGE5zRZFoCQPQByYzs4LvH6XZSKlMlsxlZ0=";
+    hash = "sha256-MF4nOPuvT1SaLgtHg5xDIjgZ+cdunb75u5KaKxVGAM8=";
   };
 
   npmDepsHash = "sha256-hY9YRAac/gr2iOQD5ionYKh1mCh4tgXGIpXjFPjcHeE=";
