From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2026-10-07 -> 1.27.1612021-unstable-2026-11-02
Date: Wed, 11 Nov 2026 05:46:25 +0000
Message-ID: <586569.patch.c4415754b694@nixpkgs.nixlore.dev>
In-Reply-To: <586569@nixpkgs.nixlore.dev>
References: <586569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586569/commits/c4415754b6946c0cbf5c3a33cc420def90c471f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 83ae5bc54dce..20834f98c22b 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-10-07";
+  version = "1.27.1612021-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "wdt";
-    rev = "fa978c431afec70234c4cfafad4f0bc6627549d1";
-    hash = "sha256-H+s0FfLYSRx7WTRR10K4TA6XXQrtXihfT7dMlbdAKjE=";
+    rev = "b9ec88a4fb6517a584e6d4127c05c7af6104a28a";
+    hash = "sha256-xH/KsJtF44csQTPitGUbpvjRai2s7p061XYtv3vUBZg=";
   };
 
   nativeBuildInputs = [ cmake ];
