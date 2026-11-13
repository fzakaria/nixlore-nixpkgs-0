From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud33: 33.0.10 -> 33.0.11
Date: Fri, 13 Nov 2026 21:49:26 +0000
Message-ID: <587859.patch.53ebf0fa6cd1@nixpkgs.nixlore.dev>
In-Reply-To: <587859@nixpkgs.nixlore.dev>
References: <587859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587859/commits/53ebf0fa6cd13c0730ce8562b6f36f6226892bcd
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff640e5a344622b344882164d7b76057e4ff8305)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 1bd146f997dd..fcb315552c59 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.10";
-    hash = "sha256-QnEQuW/YWA2P6yOkCkHQBlfpdflF4ISEhaaibXd9fK4=";
+    version = "33.0.11";
+    hash = "sha256-MmDtP7wtJV/1tBZCfBUyBlHrfrwfpsBg6RbtkHUiEgU=";
     packages = nextcloud33Packages;
   };
 
