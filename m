From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.33.0 -> 3.33.1
Date: Tue, 17 Nov 2026 12:26:37 +0000
Message-ID: <589493.patch.7cd3b8d5f8d1@nixpkgs.nixlore.dev>
In-Reply-To: <589493@nixpkgs.nixlore.dev>
References: <589493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589493/commits/7cd3b8d5f8d174b04a77785f7c4d0cfe7ba8e5e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreeRDP/FreeRDP/compare/3.33.0...3.33.1
Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.33.1
(cherry picked from commit 03ccece39ac3a7ea785d08b1dc4e87b2e54e503d)
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index f52cdde1d356..c07acbc94a20 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -70,13 +70,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.33.0";
+  version = "3.33.1";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-jp4Q4M4rtHp/3ISMx8jAMxB35Dsp2wxTHRcyPu8JnSU=";
+    hash = "sha256-MjfkJKZhVq2Kp4JvUy04CtwXZFslO6RMmOgBTIf4duk=";
   };
 
   postPatch = ''
