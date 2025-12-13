From: "banh" <chris@chrisbanh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: add wmclass to desktop file
Date: Sat, 13 Dec 2025 07:54:26 +0000
Message-ID: <470372.patch.faa438660845@nixpkgs.nixlore.dev>
In-Reply-To: <470372@nixpkgs.nixlore.dev>
References: <470372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470372/commits/faa4386608458fef2b831cb11dd6b5503e5ad78a
X-GitHub-Login: banhathome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 81f60521132d..ddf07bb60edc 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -98,6 +98,7 @@ let
         exec = "bolt-launcher";
         icon = "bolt-launcher";
         categories = [ "Game" ];
+        startupWMClass = "BoltLauncher";
       })
     ];
   });
