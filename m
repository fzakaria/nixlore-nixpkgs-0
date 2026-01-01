From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssdfs-utils: 4.65 -> 4.66
Date: Thu, 01 Jan 2026 21:42:25 +0000
Message-ID: <476043.patch.0e8be1717740@nixpkgs.nixlore.dev>
In-Reply-To: <476043@nixpkgs.nixlore.dev>
References: <476043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476043/commits/0e8be17177400173df0d808412d688fc34994953
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33a05695e6da00a7ac9c7c5d4855be035f1a946c)
---
 pkgs/by-name/ss/ssdfs-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssdfs-utils/package.nix b/pkgs/by-name/ss/ssdfs-utils/package.nix
index 4ad02dbf5829..b2da6bde8bbc 100644
--- a/pkgs/by-name/ss/ssdfs-utils/package.nix
+++ b/pkgs/by-name/ss/ssdfs-utils/package.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation {
   # as ssdfs-utils, not ssdfs-tools.
   pname = "ssdfs-utils";
   # The version is taken from `configure.ac`, there are no tags.
-  version = "4.65";
+  version = "4.66";
 
   src = fetchFromGitHub {
     owner = "dubeyko";
     repo = "ssdfs-tools";
-    rev = "256c3415a580c2bec37f98bdc6d972c10454d627";
-    hash = "sha256-HGT7hBzsbtlBud4zwWZHDrQqzA1lmnNMrCZy5oylBSQ=";
+    rev = "ac59d21d78e40b760338eadb3b18f65274d63234";
+    hash = "sha256-F1cJAPMDw4iiNzNG4D9+z0esuu3cr45EyJYD3rmHmMM=";
   };
 
   strictDeps = true;
