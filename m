From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncmy: 0.2.17 -> 0.2.18
Date: Tue, 10 Nov 2026 23:50:07 +0000
Message-ID: <586479.patch.4791631208fd@nixpkgs.nixlore.dev>
In-Reply-To: <586479@nixpkgs.nixlore.dev>
References: <586479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586479/commits/4791631208fdfdff43ea18e0a6964ed3f0a05dc8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/long2ice/asyncmy/compare/v0.2.17...v0.2.18

Changelog: https://github.com/long2ice/asyncmy/releases/tag/v0.2.18
---
 pkgs/development/python-modules/asyncmy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncmy/default.nix b/pkgs/development/python-modules/asyncmy/default.nix
index 7129a2ac3e3e..9a5f9ea34cfc 100644
--- a/pkgs/development/python-modules/asyncmy/default.nix
+++ b/pkgs/development/python-modules/asyncmy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "asyncmy";
-  version = "0.2.17";
+  version = "0.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "long2ice";
     repo = "asyncmy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-we9whcUf3Dtx7TSX8BP6cYLukBLp79QfhfYZDuGE7u0=";
+    hash = "sha256-MuI3cG4eobDb8PRjcqld00PgzQpmRY+LITq8MWC7QMw=";
   };
 
   build-system = [
