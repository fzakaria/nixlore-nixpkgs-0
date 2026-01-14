From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hyprlog: added lib where needed
Date: Wed, 14 Jan 2026 05:24:04 +0000
Message-ID: <479935.patch.95f2546dda68@nixpkgs.nixlore.dev>
In-Reply-To: <479935@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935/commits/95f2546dda683db66137a268f834e2ff8df8788b
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 57baf30a0c94..a6ec39e5f8ae 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -21,9 +21,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Hyprland focus/activity logger";
     homepage = "https://github.com/gusjengis/hyprlog";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gusjengis ];
     mainProgram = "hyprlog";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
