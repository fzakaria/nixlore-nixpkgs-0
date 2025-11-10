From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2025-09-18 -> 1.27.1612021-unstable-2025-11-07
Date: Mon, 10 Nov 2025 14:44:33 +0000
Message-ID: <460366.patch.288536b9e376@nixpkgs.nixlore.dev>
In-Reply-To: <460366@nixpkgs.nixlore.dev>
References: <460366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460366/commits/288536b9e376a65dd51d36aabf6d6d873268fdae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index b4cd2c1e59ef..b8b394e8a3c2 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2025-09-18";
+  version = "1.27.1612021-unstable-2025-11-07";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "wdt";
-    rev = "42ec3e543655a4ca91052e9cd75f8fa6ebc4a817";
-    sha256 = "sha256-VuK8zYCcpdS+FQU3/owPEdXH+R2aTao2nMnKOWw1rTM=";
+    rev = "8e9e24e747192354de66993af463be76b28c4468";
+    sha256 = "sha256-B3eVZLgeSR/texyy152eRMs/WDCY5CW1tzGS4FynCjQ=";
   };
 
   nativeBuildInputs = [ cmake ];
