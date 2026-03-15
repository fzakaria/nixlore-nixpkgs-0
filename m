From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tyro: 1.0.8 -> 1.0.9
Date: Sun, 15 Mar 2026 02:33:01 +0000
Message-ID: <499967.patch.1e71c373424d@nixpkgs.nixlore.dev>
In-Reply-To: <499967@nixpkgs.nixlore.dev>
References: <499967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499967/commits/1e71c373424d829aa00f81979fb8ef40392bea10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tyro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tyro/default.nix b/pkgs/development/python-modules/tyro/default.nix
index c7e5298da2a8..0efcac5263ef 100644
--- a/pkgs/development/python-modules/tyro/default.nix
+++ b/pkgs/development/python-modules/tyro/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "tyro";
-  version = "1.0.8";
+  version = "1.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brentyi";
     repo = "tyro";
     tag = "v${version}";
-    hash = "sha256-GTgbzGIIZrkMUgjqMWZVXRVhp9mcxfnDQ/dRApotjww=";
+    hash = "sha256-glh2u+Jmr4zxGwM/w6qo33PDgzgX6fmxDMx1CVupQWE=";
   };
 
   build-system = [ hatchling ];
