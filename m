From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gns3-server: 2.2.51 -> 2.2.54
Date: Sun, 16 Nov 2025 09:36:41 +0000
Message-ID: <462174.patch.dd32c973c249@nixpkgs.nixlore.dev>
In-Reply-To: <462174@nixpkgs.nixlore.dev>
References: <462174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462174/commits/dd32c973c2493a088428ed8fe8e7c5e23ca3dca1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build with newer async-timeout
---
 pkgs/applications/networking/gns3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/gns3/default.nix b/pkgs/applications/networking/gns3/default.nix
index 61ef3cba0302..fa3ffcd39695 100644
--- a/pkgs/applications/networking/gns3/default.nix
+++ b/pkgs/applications/networking/gns3/default.nix
@@ -27,13 +27,13 @@ in
 
   serverStable = mkServer {
     channel = "stable";
-    version = "2.2.51";
-    hash = "sha256-Yw6RvHZzVU2wWXVxvuIu7GLFyqjakwqJ0EV6H0ZdVcQ=";
+    version = "2.2.54";
+    hash = "sha256-ih/9zIJtex9ikZ4oCuyYEjZ3U/BtxDojOz6FnJ0HOYU=";
   };
 
   serverPreview = mkServer {
     channel = "stable";
-    version = "2.2.51";
-    hash = "sha256-Yw6RvHZzVU2wWXVxvuIu7GLFyqjakwqJ0EV6H0ZdVcQ=";
+    version = "2.2.54";
+    hash = "sha256-ih/9zIJtex9ikZ4oCuyYEjZ3U/BtxDojOz6FnJ0HOYU=";
   };
 }
