From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud35: 35.0.3 -> 35.0.4
Date: Thu, 10 Dec 2026 16:00:01 +0000
Message-ID: <600394.patch.3f551f037ccb@nixpkgs.nixlore.dev>
In-Reply-To: <600394@nixpkgs.nixlore.dev>
References: <600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600394/commits/3f551f037ccb80ce91a65c09a58fc9b16aad5a5c
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index d2d7a9dd79ce..53e76dd429cd 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -74,8 +74,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.3";
-    hash = "sha256-WEAUQM6Bt/jURajCqAJ1crYW74NZL5axIf0V7Ioa7TU=";
+    version = "35.0.4";
+    hash = "sha256-USumGliqAz1Cwf5nJjfCbDgmt4aE4YJg8UR6VdPR1ew=";
     packages = nextcloud35Packages;
   };
 
