From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bravado-core: 6.3.1 -> 6.4.1
Date: Fri, 15 May 2026 07:45:31 +0000
Message-ID: <520351.patch.b6718ca8ec59@nixpkgs.nixlore.dev>
In-Reply-To: <520351@nixpkgs.nixlore.dev>
References: <520351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520351/commits/b6718ca8ec59e50da4239b2d778470d23d73d969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bravado-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
index 1ba87cf8320f..6d5fcad55eb5 100644
--- a/pkgs/development/python-modules/bravado-core/default.nix
+++ b/pkgs/development/python-modules/bravado-core/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "bravado-core";
-  version = "6.3.1";
+  version = "6.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Yelp";
     repo = "bravado-core";
     rev = "v${version}";
-    hash = "sha256-tMrGNezHtmSwuZOdTI+dMIFZ8SWi38LoOWevdwHcKr8=";
+    hash = "sha256-P6R1Pmhddyy1iwQuem8YVDFFrQ4qxHzASZQbqpMZXeI=";
   };
 
   build-system = [ setuptools ];
