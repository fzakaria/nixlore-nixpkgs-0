From: "poyo86" <232233992+poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webcord: pin nodejs to nodejs_22
Date: Mon, 12 Jan 2026 14:30:04 +0000
Message-ID: <479371.patch.00ec4f0d7b48@nixpkgs.nixlore.dev>
In-Reply-To: <479371@nixpkgs.nixlore.dev>
References: <479371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479371/commits/00ec4f0d7b48d74a6da2b6372e3fc6a85fc3424d
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcord/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 4745e161c981..64230ad11491 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -7,9 +7,10 @@
   xdg-utils,
   electron_39,
   makeDesktopItem,
+  nodejs_22,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage.override { nodejs = nodejs_22; } rec {
   pname = "webcord";
   version = "4.12.1";
 
