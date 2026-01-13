From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] changed hash
Date: Tue, 13 Jan 2026 23:23:35 +0000
Message-ID: <479859.patch.8c4c8a84d4b5@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/8c4c8a84d4b5674293ae48696338a18823b7e32f
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 41f37ef0fc5e..e4f977a4fc42 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     owner = "gusjengis";
     repo = "hyprlog";
     rev = "v${version}";
-    hash = "sha256-HvsJGBQd9TRSBJtvai4uHnRGtciN19BL2xnUMBqh5pg=";
+    hash = "sha256-bvsJGBQd9TRSBJtvai4uHnRGtciN19BL2xnUMBqh5pg=";
   };
 
   cargoLock = {
