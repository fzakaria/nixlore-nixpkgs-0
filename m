From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.27.1 -> 3.29.0
Date: Fri, 17 Jul 2026 06:54:14 +0000
Message-ID: <542834.patch.78ee5ed2d29e@nixpkgs.nixlore.dev>
In-Reply-To: <542834@nixpkgs.nixlore.dev>
References: <542834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542834/commits/78ee5ed2d29e3ca43bdc4ff6bb1815cad92ae942
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreeRDP/FreeRDP/compare/3.27.1...3.29.0

Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.28.0
Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.29.0
(cherry picked from commit 7bbb33f48c390831fcfeffb981f5a55ff9aca95a)
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 0c702c87a2d6..ec44e94242d8 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -70,13 +70,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.27.1";
+  version = "3.29.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-4U3QC1hka+qTQ0F7GqKPiMVwkkFeJvbjNtom5A7V/Sg=";
+    hash = "sha256-LTRV1vRTMR8015iFXZIEjz6ApN5kg1+T2nGZWJ873zY=";
   };
 
   postPatch = ''
