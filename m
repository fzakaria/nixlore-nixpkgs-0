From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doge: 3.9.0 -> 3.9.1
Date: Thu, 05 Mar 2026 18:38:08 +0000
Message-ID: <496965.patch.0fe38fba6d41@nixpkgs.nixlore.dev>
In-Reply-To: <496965@nixpkgs.nixlore.dev>
References: <496965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496965/commits/0fe38fba6d41e5b779deb7bda6b1267e5d1d7fa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doge/package.nix b/pkgs/by-name/do/doge/package.nix
index 83b5ee893048..3a5c8609db37 100644
--- a/pkgs/by-name/do/doge/package.nix
+++ b/pkgs/by-name/do/doge/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "doge";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Olivia5k";
     repo = "doge";
     tag = finalAttrs.version;
-    hash = "sha256-aJ1SFehjKiSc7osf5BOB1xjDnrkVXp37PQ5bNpbv1Mk=";
+    hash = "sha256-Bvk6LZT4H5ge+n/CuUI42d3OXOxZfHp+kGG74o10yac=";
   };
 
   build-system = [ python3Packages.hatchling ];
