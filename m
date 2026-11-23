From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2026-11-02 -> 1.27.1612021-unstable-2026-11-12
Date: Mon, 23 Nov 2026 08:13:34 +0000
Message-ID: <592005.patch.6d286b59f275@nixpkgs.nixlore.dev>
In-Reply-To: <592005@nixpkgs.nixlore.dev>
References: <592005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592005/commits/6d286b59f275ed68590422e01b9644d631203b9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 20834f98c22b..3744eabf4c40 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-11-02";
+  version = "1.27.1612021-unstable-2026-11-12";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "wdt";
-    rev = "b9ec88a4fb6517a584e6d4127c05c7af6104a28a";
-    hash = "sha256-xH/KsJtF44csQTPitGUbpvjRai2s7p061XYtv3vUBZg=";
+    rev = "53782c6ef42d03dfca84f5e89de3d114521ecad7";
+    hash = "sha256-dj+PDi9gxKgYhRRBpqEQlBFEnqtxpdOHLqqrT2LbJhk=";
   };
 
   nativeBuildInputs = [ cmake ];
