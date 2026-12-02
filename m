From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haguichi: 1.5.4 -> 1.5.5
Date: Wed, 02 Dec 2026 02:03:13 +0000
Message-ID: <596376.patch.d5c736d46e3f@nixpkgs.nixlore.dev>
In-Reply-To: <596376@nixpkgs.nixlore.dev>
References: <596376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596376/commits/d5c736d46e3feec1bcdd5eda4ccc1a6191b7ab1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haguichi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haguichi/package.nix b/pkgs/by-name/ha/haguichi/package.nix
index 8b12b5f86afb..2f7ad465a28d 100644
--- a/pkgs/by-name/ha/haguichi/package.nix
+++ b/pkgs/by-name/ha/haguichi/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "haguichi";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "ztefn";
     repo = "haguichi";
     tag = finalAttrs.version;
-    hash = "sha256-BKpHAlhxd8Zy/ZpPkLhXqlgZsil9JEZmVmHis1gte4Q=";
+    hash = "sha256-BRCsVDkaiStcCz/FAxDA9P4fbpiOAeBbvkIBCJmgmbk=";
   };
 
   strictDeps = true;
