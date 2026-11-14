From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] python3Packages.mypy-boto3-vpc-lattice: 1.44.0 -> 1.44.3
Date: Sat, 14 Nov 2026 08:57:12 +0000
Message-ID: <588027.patch.84bb4dc9cb56@nixpkgs.nixlore.dev>
In-Reply-To: <588027@nixpkgs.nixlore.dev>
References: <588027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588027/commits/84bb4dc9cb56c0f158c4cb5b1bd431b973b069be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3847c28f124b..ba29076ac165 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1382,8 +1382,8 @@ in
       "sha256-Wru7Xj5yL74i6gcqXwpRbK1nPm1mN5UrH4Fe3yn7QzE=";
 
   mypy-boto3-vpc-lattice =
-    buildMypyBoto3Package "vpc-lattice" "1.44.0"
-      "sha256-aJ/59r81OyDJR2m+S1E/ykndBqcqQ9rmt8NWWzjjeKs=";
+    buildMypyBoto3Package "vpc-lattice" "1.44.3"
+      "sha256-UxgRjfBNini7DRqdn5lRojy6AqtJ2vLAnzcfd+QmL9c=";
 
   mypy-boto3-waf =
     buildMypyBoto3Package "waf" "1.44.0"
