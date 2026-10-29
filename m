From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimsort: 1.17.1 -> 1.17.4
Date: Thu, 29 Oct 2026 14:54:21 +0000
Message-ID: <580547.patch.7114d1c3dcce@nixpkgs.nixlore.dev>
In-Reply-To: <580547@nixpkgs.nixlore.dev>
References: <580547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580547/commits/7114d1c3dcce2c581b6f9821548ba22813014838
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index fb2bddff62cb..ac5e0fbde03c 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -15,13 +15,13 @@
 }:
 let
   pname = "rimsort";
-  version = "1.17.1";
+  version = "1.17.4";
 
   src = fetchFromGitHub {
     owner = "RimSort";
     repo = "RimSort";
     tag = "v${version}";
-    hash = "sha256-GtXzpJlA4x4fpEq+Ku6ObmzTUNWk7cVQP93P4NkdknU=";
+    hash = "sha256-gxHY4DRfrjx4Wc/nIU6H+ifs8vNdyhsQG0hX2y2lZFo=";
     fetchSubmodules = true;
   };
 
