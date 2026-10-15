From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud35: 35.0.1 -> 35.0.2
Date: Thu, 15 Oct 2026 21:05:45 +0000
Message-ID: <574606.patch.8960982078ed@nixpkgs.nixlore.dev>
In-Reply-To: <574606@nixpkgs.nixlore.dev>
References: <574606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574606/commits/8960982078edd10647774ceed199e8ad3145fa6b
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f65811676e7332b84d6a627a76ed44c99ae1195)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index a8c5722f604d..1bd146f997dd 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -77,8 +77,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.1";
-    hash = "sha256-ftMF6IAZLYBLqDF5oZ3SIldnlgjWMWGmEc4/ipGNKqY=";
+    version = "35.0.2";
+    hash = "sha256-38eVXq7FYh3pDgMdEPdgBhc7Pz4x1dbhdIIdHaFPFi0=";
     packages = nextcloud35Packages;
   };
 
