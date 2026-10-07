From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyalsa: 2.0.0-unstable-2026-07-27 -> 2.0.0-unstable-2026-09-29
Date: Wed, 07 Oct 2026 04:01:43 +0000
Message-ID: <571171.patch.3832f66d9229@nixpkgs.nixlore.dev>
In-Reply-To: <571171@nixpkgs.nixlore.dev>
References: <571171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571171/commits/3832f66d9229971d595fcff38df7ac24fcb071ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyalsa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index de827704e4c8..dd3fde0dd6a7 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyalsa";
-  version = "2.0.0-unstable-2026-07-27";
+  version = "2.0.0-unstable-2026-09-29";
 
   src = fetchFromGitHub {
     owner = "tinyalsa";
     repo = "tinyalsa";
-    rev = "9fab97ca07184371ecad81154d1dadb09d0fa7cf";
-    hash = "sha256-+/wz0pwyF1kulUA5kjFGVOwbSkunEU+WzsZf/UsCEVk=";
+    rev = "961babfe962e71d952ae734074cc89576b28a9e7";
+    hash = "sha256-esuw40BFAKjYhLigflTWQoixcZkQ0e/Mc1UO/pNE05E=";
   };
 
   separateDebugInfo = true;
