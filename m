From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2026-09-15 -> 1.27.1612021-unstable-2026-10-07
Date: Sat, 17 Oct 2026 22:31:09 +0000
Message-ID: <575426.patch.356bee7863bb@nixpkgs.nixlore.dev>
In-Reply-To: <575426@nixpkgs.nixlore.dev>
References: <575426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575426/commits/356bee7863bb1e0b61b03fbef1ff76454ad77817
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 30d33a89d483..38a066611797 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-09-15";
+  version = "1.27.1612021-unstable-2026-10-07";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "wdt";
-    rev = "15ff798e01fb192fbdbf093d26d10933ffe46df5";
-    hash = "sha256-aSOyGxqIV7J0dO5lK9xgJyOLXB1NwNDo84RR3Nq1oyU=";
+    rev = "fa978c431afec70234c4cfafad4f0bc6627549d1";
+    hash = "sha256-H+s0FfLYSRx7WTRR10K4TA6XXQrtXihfT7dMlbdAKjE=";
   };
 
   nativeBuildInputs = [ cmake ];
