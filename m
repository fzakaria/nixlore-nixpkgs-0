From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-matter-hub: 2.0.41 -> 2.0.42
Date: Sun, 26 Apr 2026 22:55:14 +0000
Message-ID: <513809.patch.67ed4a669622@nixpkgs.nixlore.dev>
In-Reply-To: <513809@nixpkgs.nixlore.dev>
References: <513809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513809/commits/67ed4a66962248881e95805905a8709f12c4043e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RiDDiX/home-assistant-matter-hub/compare/v2.0.41...v2.0.42

Changelog: https://github.com/RiDDiX/home-assistant-matter-hub/releases/tag/v2.0.42
---
 pkgs/by-name/ho/home-assistant-matter-hub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
index 6323bcf13e15..ed0600ff358f 100644
--- a/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
+++ b/pkgs/by-name/ho/home-assistant-matter-hub/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-assistant-matter-hub";
-  version = "2.0.41";
+  version = "2.0.42";
 
   src = fetchFromGitHub {
     owner = "RiDDiX";
     repo = "home-assistant-matter-hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+W0HjULERuW+RY7938xGnEXwmCpkumLpUlZmvfuhX2Y=";
+    hash = "sha256-joaw/YrDmYhfxRwr73IMc2FVEOG6zSlLGIru9lHKHjo=";
   };
 
   # The bundled cli.js imports transitive dependencies (e.g. @noble/curves)
