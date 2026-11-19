From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deltachat-desktop: 2.69.0 -> 2.69.1
Date: Thu, 19 Nov 2026 16:14:23 +0000
Message-ID: <590511.patch.986fc3fcecc6@nixpkgs.nixlore.dev>
In-Reply-To: <590511@nixpkgs.nixlore.dev>
References: <590511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590511/commits/986fc3fcecc6f2183364cebb9e98b3f5c9b698f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deltachat/deltachat-desktop/compare/v2.69.0...v2.69.1

Changelog: https://github.com/deltachat/deltachat-desktop/blob/v2.69.1/CHANGELOG.md
---
 pkgs/by-name/de/deltachat-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 8cc2a4873aab..27cd327d8fd9 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   copyDesktopItems,
-  electron_44,
+  electron_45,
   fetchFromGitHub,
   deltachat-rpc-server,
   makeDesktopItem,
@@ -34,25 +34,25 @@ let
       hash = "sha256-g0V81l7FQFyQloHJ3hQAp3p+2QPjbIa/zBJEarrPU4g=";
     };
   };
-  electron = electron_44;
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltachat-desktop";
-  version = "2.69.0";
+  version = "2.69.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deltachat";
     repo = "deltachat-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dWkZgGiKr+iz8/jnY43GwW0fLeik4noX08UB+cVlq4M=";
+    hash = "sha256-XAHOFCQGkTBsuWTGimxyIU1BAKo44myvj+0jYNPkezQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-3EV+aHZHWYL2F35YqdOEY6x54ewSJwgb7NbuPQgbI/I=";
+    hash = "sha256-hWv0PnU/4qM3/u1XkCSNHu77+pgIOkx9L/f9U8e5Ugw=";
   };
 
   strictDeps = true;
