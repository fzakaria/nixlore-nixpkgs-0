From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.33.0 -> 3.33.1
Date: Mon, 16 Nov 2026 22:40:06 +0000
Message-ID: <589212.patch.03ccece39ac3@nixpkgs.nixlore.dev>
In-Reply-To: <589212@nixpkgs.nixlore.dev>
References: <589212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589212/commits/03ccece39ac3a7ea785d08b1dc4e87b2e54e503d
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreeRDP/FreeRDP/compare/3.33.0...3.33.1
Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.33.1
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 81b85fca7d7d..63e4ca8c8775 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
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
