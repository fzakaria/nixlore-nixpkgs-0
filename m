From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homematicip: 2.19.1 -> 2.20.0
Date: Fri, 30 Oct 2026 09:05:30 +0000
Message-ID: <580877.patch.35590ef88c7c@nixpkgs.nixlore.dev>
In-Reply-To: <580877@nixpkgs.nixlore.dev>
References: <580877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580877/commits/35590ef88c7ce01b444f62879faffd3ec1f16341
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hahn-th/homematicip-rest-api/compare/2.19.1...2.20.0

Changelog: https://github.com/hahn-th/homematicip-rest-api/releases/tag/2.20.0
---
 pkgs/development/python-modules/homematicip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 93c039a3e0ff..12bfe90b317e 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homematicip";
-  version = "2.19.1";
+  version = "2.20.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
     tag = finalAttrs.version;
-    hash = "sha256-7QpGiJ9OHlgKJY8WRTC7FlJoGz+LllP6YIqAWtBdHSE=";
+    hash = "sha256-9v+bbTXBvbkc5zUDm6ZQs1S5dl7KE9VhCmHfLLyoQ1s=";
   };
 
   build-system = [
