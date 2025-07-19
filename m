From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hevea: 2.36 -> 2.37
Date: Sat, 19 Jul 2025 12:46:02 +0000
Message-ID: <426661.patch.f32ab6f2bfba@nixpkgs.nixlore.dev>
In-Reply-To: <426661@nixpkgs.nixlore.dev>
References: <426661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426661/commits/f32ab6f2bfbaf507243e19f5254c5c86651b9263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hevea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hevea/package.nix b/pkgs/by-name/he/hevea/package.nix
index 0fb630a81fa6..ba31818f024b 100644
--- a/pkgs/by-name/he/hevea/package.nix
+++ b/pkgs/by-name/he/hevea/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "hevea";
-  version = "2.36";
+  version = "2.37";
 
   src = fetchurl {
     url = "https://hevea.inria.fr/distri/hevea-${version}.tar.gz";
-    sha256 = "sha256-XWdZ13AqKVx2oSwbKhoWdUqw7B/+1z/J0LE4tB5yBkg=";
+    sha256 = "sha256-tuk/B/WBedZbTrfoxKXV9otKJfEEwCmmL8kVTpPhr1k=";
   };
 
   strictDeps = true;
