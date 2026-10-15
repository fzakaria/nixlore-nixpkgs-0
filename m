From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-s3transfer: 0.16.0 -> 0.19.2
Date: Thu, 15 Oct 2026 00:10:38 +0000
Message-ID: <574198.patch.8cb984ad9cbe@nixpkgs.nixlore.dev>
In-Reply-To: <574198@nixpkgs.nixlore.dev>
References: <574198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574198/commits/8cb984ad9cbe22902f2dd6aef32a9a7a606239e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-s3transfer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-s3transfer/default.nix b/pkgs/development/python-modules/types-s3transfer/default.nix
index f02f69da9be4..8b07e54fa7b6 100644
--- a/pkgs/development/python-modules/types-s3transfer/default.nix
+++ b/pkgs/development/python-modules/types-s3transfer/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-s3transfer";
-  version = "0.16.0";
+  version = "0.19.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_s3transfer";
     inherit version;
-    hash = "sha256-tGNkcgJMXitiJ4xbdZZh7+tSqBhRzeXwkvJBALHstEM=";
+    hash = "sha256-KnioBsCbEfxtWXVkAq3ia0m5OoWsbyCaOeJJghHGpBs=";
   };
 
   build-system = [ setuptools ];
