From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmfakecloud: 0.0.31 -> 0.0.32
Date: Mon, 26 Oct 2026 23:11:17 +0000
Message-ID: <579431.patch.775b6e3928b1@nixpkgs.nixlore.dev>
In-Reply-To: <579431@nixpkgs.nixlore.dev>
References: <579431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579431/commits/775b6e3928b1db9ae3a02624868a87848e6e2699
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmfakecloud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmfakecloud/package.nix b/pkgs/by-name/rm/rmfakecloud/package.nix
index f62891b6639c..054ab143f7e7 100644
--- a/pkgs/by-name/rm/rmfakecloud/package.nix
+++ b/pkgs/by-name/rm/rmfakecloud/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule rec {
   pname = "rmfakecloud";
-  version = "0.0.31";
+  version = "0.0.32";
 
   src = fetchFromGitHub {
     owner = "ddvk";
     repo = "rmfakecloud";
     tag = "v${version}";
-    hash = "sha256-0eESaBe9FGqDrAumS8ANEEaB4FgbZsgWX1487J3Li4I=";
+    hash = "sha256-ioro1E6eM9G5912gI2+QMyFZmNi7/+DETIZFUBnhhFw=";
   };
 
   vendorHash = "sha256-A+y63w+sEleXFh4ZHgFo1IhsQ2KhqqKW4vRPi393atI=";
