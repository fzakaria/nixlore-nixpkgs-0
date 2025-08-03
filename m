From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] render50: 9.2.8 -> 9.2.10
Date: Sun, 03 Aug 2025 14:39:07 +0000
Message-ID: <430657.patch.57a3cd1fbc47@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/57a3cd1fbc47185b047613f7022f419a6e5289c2
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/render50/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/render50/package.nix b/pkgs/by-name/re/render50/package.nix
index 132d1a76af3e..22d62f2db5e1 100644
--- a/pkgs/by-name/re/render50/package.nix
+++ b/pkgs/by-name/re/render50/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "render50";
-  version = "9.2.8";
+  version = "9.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "render50";
     tag = "v${version}";
-    hash = "sha256-ZCSd1Y7PPVkMQWkEgcaqh3Ypy8OrWxI9iM2HMVT/VeA=";
+    hash = "sha256-YaLLWrae8vgOYLmfFlPa6WkKGNlUj+n76NRpg0qm6QI=";
   };
 
   build-system = [
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
     description = "Generate syntax-highlighted PDFs of source code";
     homepage = "https://cs50.readthedocs.io/render50/";
     downloadPage = "https://github.com/cs50/render50";
-    changelog = "https://github.com/cs50/render50/releases/tag/v${version}";
+    changelog = "https://github.com/cs50/render50/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
