From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud35: 35.0.3 -> 35.0.4
Date: Thu, 10 Dec 2026 20:16:39 +0000
Message-ID: <600484.patch.30f1f599335e@nixpkgs.nixlore.dev>
In-Reply-To: <600484@nixpkgs.nixlore.dev>
References: <600484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600484/commits/30f1f599335ed5966162d5976b3d4be5f75d381a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f551f037ccb80ce91a65c09a58fc9b16aad5a5c)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 42a483cc126e..81dc83737fd7 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -67,8 +67,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.3";
-    hash = "sha256-WEAUQM6Bt/jURajCqAJ1crYW74NZL5axIf0V7Ioa7TU=";
+    version = "35.0.4";
+    hash = "sha256-USumGliqAz1Cwf5nJjfCbDgmt4aE4YJg8UR6VdPR1ew=";
     packages = nextcloud35Packages;
   };
 
