From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohue: 4.8.1 -> 4.8.2
Date: Thu, 30 Jul 2026 17:23:32 +0000
Message-ID: <547462.patch.2db3acc088c8@nixpkgs.nixlore.dev>
In-Reply-To: <547462@nixpkgs.nixlore.dev>
References: <547462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547462/commits/2db3acc088c8c487f4db9d3ae4d5472e20a1e534
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiohue/compare/4.8.1...4.8.2

Changelog: https://github.com/home-assistant-libs/aiohue/releases/tag/4.8.2
---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index 98d6e5a885c6..fb8c9bceedb8 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.8.1";
+  version = "4.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-Ex1ofLnpoO2oVQ3bc0Fy1kaSd1JGoL8DmnOgFRwz3D8=";
+    hash = "sha256-Tt1qfUMw6C+nI+78LBcJ90Kqf2T7QHxSWYLgxVuauEc=";
   };
 
   postPatch = ''
