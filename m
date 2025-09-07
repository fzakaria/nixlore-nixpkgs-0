From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] kdePackages.dynamic-workspaces: remove federicoschonborn from maintainers
Date: Sun, 07 Sep 2025 19:06:40 +0000
Message-ID: <441011.patch.4b24e00383ee@nixpkgs.nixlore.dev>
In-Reply-To: <441011@nixpkgs.nixlore.dev>
References: <441011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441011/commits/4b24e00383ee5264815b09688c1b2d9750ac5c24
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/kde/third-party/dynamic-workspaces/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/third-party/dynamic-workspaces/default.nix b/pkgs/kde/third-party/dynamic-workspaces/default.nix
index 39837e11d96c..701c371dbf6e 100644
--- a/pkgs/kde/third-party/dynamic-workspaces/default.nix
+++ b/pkgs/kde/third-party/dynamic-workspaces/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     description = "KWin script that automatically adds/removes virtual desktops";
     homepage = "https://github.com/maurges/dynamic_workspaces";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ federicoschonborn ];
+    maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.all;
   };
 }
