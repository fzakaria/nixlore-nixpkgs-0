From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] added hash
Date: Tue, 13 Jan 2026 23:23:34 +0000
Message-ID: <479859.patch.41d824f1953f@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/41d824f1953f1bdc445a64875cdf9e9356acf802
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 1d69f6e4984e..41f37ef0fc5e 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     owner = "gusjengis";
     repo = "hyprlog";
     rev = "v${version}";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    hash = "sha256-HvsJGBQd9TRSBJtvai4uHnRGtciN19BL2xnUMBqh5pg=";
   };
 
   cargoLock = {
