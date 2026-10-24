From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.asyncmy: 0.2.16 -> 0.2.17
Date: Sat, 24 Oct 2026 17:21:47 +0000
Message-ID: <578397.patch.d3f806e870ac@nixpkgs.nixlore.dev>
In-Reply-To: <578397@nixpkgs.nixlore.dev>
References: <578397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578397/commits/d3f806e870acacedac4c5dbfa4d6f529b4b88a4a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/long2ice/asyncmy/compare/v0.2.16...v0.2.17

Changelog: https://github.com/long2ice/asyncmy/releases/tag/v0.2.17
---
 pkgs/development/python-modules/asyncmy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncmy/default.nix b/pkgs/development/python-modules/asyncmy/default.nix
index c9d3f476e274..7129a2ac3e3e 100644
--- a/pkgs/development/python-modules/asyncmy/default.nix
+++ b/pkgs/development/python-modules/asyncmy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncmy";
-  version = "0.2.16";
+  version = "0.2.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "long2ice";
     repo = "asyncmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j2rEkbjJkZ5NI9wWktOsbP4hVLg0oW1LBk3h+8tESJw=";
+    hash = "sha256-we9whcUf3Dtx7TSX8BP6cYLukBLp79QfhfYZDuGE7u0=";
   };
 
   build-system = [
