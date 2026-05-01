From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-matter-hub: 2.0.42 -> 2.0.43
Date: Fri, 01 May 2026 11:49:03 +0000
Message-ID: <515395.patch.50ad62071b2b@nixpkgs.nixlore.dev>
In-Reply-To: <515395@nixpkgs.nixlore.dev>
References: <515395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515395/commits/50ad62071b2b2f062228b0dfac337453db50cd3d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RiDDiX/home-assistant-matter-hub/compare/v2.0.42...v2.0.43

Changelog: https://github.com/RiDDiX/home-assistant-matter-hub/releases/tag/v2.0.43
---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index ed0600ff358f..9b45a6d213b0 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-assistant-matter-hub";
-  version = "2.0.42";
+  version = "2.0.43";
 
   src = fetchFromGitHub {
     owner = "RiDDiX";
     repo = "home-assistant-matter-hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-joaw/YrDmYhfxRwr73IMc2FVEOG6zSlLGIru9lHKHjo=";
+    hash = "sha256-Dls5TglEIFvVGpg8ENTb6IhCwJermmREHuJnalF4kJ4=";
   };
 
   # The bundled cli.js imports transitive dependencies (e.g. @noble/curves)
