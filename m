From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] wdt: 1.27.1612021-unstable-2026-06-26 -> 1.27.1612021-unstable-2026-09-15
Date: Wed, 16 Sep 2026 23:00:55 +0000
Message-ID: <564045.patch.a78d5a8d43af@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/a78d5a8d43afd8713c4b1c3cf0bf962d6185fee5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 06221d6d2f0b..30d33a89d483 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-06-26";
+  version = "1.27.1612021-unstable-2026-09-15";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "wdt";
-    rev = "ee01f20850558d5c6a0e1fc3cf9d12cd1702c18a";
-    hash = "sha256-YReA7lBSeWRZHpF4E7yY6HuabRUOT6Aipk9dgjlTuik=";
+    rev = "15ff798e01fb192fbdbf093d26d10933ffe46df5";
+    hash = "sha256-aSOyGxqIV7J0dO5lK9xgJyOLXB1NwNDo84RR3Nq1oyU=";
   };
 
   nativeBuildInputs = [ cmake ];
