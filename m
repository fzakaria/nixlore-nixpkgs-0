From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.narwhals: 2.25.0 -> 2.29.0
Date: Fri, 20 Nov 2026 13:37:56 +0000
Message-ID: <590863.patch.ec5d46ca8cfb@nixpkgs.nixlore.dev>
In-Reply-To: <590863@nixpkgs.nixlore.dev>
References: <590863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590863/commits/ec5d46ca8cfbc93ea4abebeb6d7b066224af435e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/narwhals-dev/narwhals/compare/v2.25.0...v2.29.0

Changelog: https://github.com/narwhals-dev/narwhals/releases/tag/v2.29.0
---
 pkgs/development/python-modules/narwhals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index aefbe378e0e5..996618df169a 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "narwhals";
-  version = "2.25.0";
+  version = "2.29.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "narwhals-dev";
     repo = "narwhals";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zw45xT54D8LeaJRyMxWhFGUBzSmDmLTzpISk2zPSbLY=";
+    hash = "sha256-kjxjX2ehznyFBt5GwDX+9iRBV41jekySs5Z4gRh6TXY=";
   };
 
   postPatch = ''
