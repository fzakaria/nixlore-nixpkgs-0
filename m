From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diun: 4.33.0 -> 4.33.1
Date: Mon, 26 Oct 2026 21:12:12 +0000
Message-ID: <579395.patch.54a13a30807e@nixpkgs.nixlore.dev>
In-Reply-To: <579395@nixpkgs.nixlore.dev>
References: <579395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579395/commits/54a13a30807e83ed391d860b9c5d243b0d286a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
index baa92a0cc4e2..d9e2dea34064 100644
--- a/pkgs/by-name/di/diun/package.nix
+++ b/pkgs/by-name/di/diun/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "diun";
-  version = "4.33.0";
+  version = "4.33.1";
 
   src = fetchFromGitHub {
     owner = "crazy-max";
     repo = "diun";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EVIT6au5B3wzb5xTc2o/sY7p3+tT5lWjlzQX5HdQNkA=";
+    hash = "sha256-jEA5zPrnDwkY3QWt/0BTmMExFsACXgaRBiSjLyZBf9M=";
   };
   vendorHash = null;
 
