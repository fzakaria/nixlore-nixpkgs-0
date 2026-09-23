From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm-astronaut: 0-unstable-2026-07-06 -> 0-unstable-2026-09-18
Date: Wed, 23 Sep 2026 01:37:20 +0000
Message-ID: <566060.patch.56599ce35447@nixpkgs.nixlore.dev>
In-Reply-To: <566060@nixpkgs.nixlore.dev>
References: <566060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566060/commits/56599ce354472365943e405f8b21f70f42935ffe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 1e1083934f43..6e25e8650ed2 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "sddm-astronaut";
-  version = "0-unstable-2026-07-06";
+  version = "0-unstable-2026-09-18";
 
   src = fetchFromGitHub {
     owner = "Keyitdev";
     repo = "sddm-astronaut-theme";
-    rev = "292c87b770ff9eab1903dd2c6ddff466faf87fb0";
-    hash = "sha256-O/EMJc1j2TRF3W+vuurzA9j5eG1OXSjGFrYxQbp99KU=";
+    rev = "abb3163c724935af888ba5ea9ac0c4f22afd8048";
+    hash = "sha256-BujSjoQlMH6PZIfn3Ox7hp6JFb2aRGtALOnpAGqqyNE=";
   };
 
   dontWrapQtApps = true;
