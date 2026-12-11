From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud35: 35.0.3 -> 35.0.4
Date: Fri, 11 Dec 2026 08:07:59 +0000
Message-ID: <600673.patch.e048e6577375@nixpkgs.nixlore.dev>
In-Reply-To: <600673@nixpkgs.nixlore.dev>
References: <600673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600673/commits/e048e6577375ee8fe0a76d32b43bf9e1397b5901
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f551f037ccb80ce91a65c09a58fc9b16aad5a5c)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 9c6956f7f521..67b7fcd4ec1a 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -77,8 +77,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.3";
-    hash = "sha256-WEAUQM6Bt/jURajCqAJ1crYW74NZL5axIf0V7Ioa7TU=";
+    version = "35.0.4";
+    hash = "sha256-USumGliqAz1Cwf5nJjfCbDgmt4aE4YJg8UR6VdPR1ew=";
     packages = nextcloud35Packages;
   };
 
