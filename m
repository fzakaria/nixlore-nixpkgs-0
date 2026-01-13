From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] changed hash
Date: Tue, 13 Jan 2026 23:23:38 +0000
Message-ID: <479859.patch.d7e6212f159a@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/d7e6212f159ac7a37e95c3f404ff62d847b9f2cf
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 619d7626ef65..3f567a8ed5c0 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     owner = "gusjengis";
     repo = "hyprlog";
     rev = "v${version}";
-    hash = "sha256-EnGGHN35Zd2hkTcFuKhHK2bpZJrxFIbkheGcLIRZY6b=";
+    hash = "sha256-GQ/vF5Ebp3l2C6GgCqSFMK25xHTgJINByqV8ksm/Vl0=";
   };
 
   cargoLock = {
