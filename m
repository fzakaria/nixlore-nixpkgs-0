From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nextcloud32: 32.0.5 -> 32.0.6
Date: Fri, 13 Feb 2026 14:47:57 +0000
Message-ID: <490129.patch.dfd44cd627f0@nixpkgs.nixlore.dev>
In-Reply-To: <490129@nixpkgs.nixlore.dev>
References: <490129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490129/commits/dfd44cd627f051eb208d61732817922025ce4c95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud-releases/server/releases/tag/v32.0.6
(cherry picked from commit 5ff0df0e75ea09535e7e83aecef0355906cccf44)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index f6a162c4fc15..59d08dab8ef3 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -59,8 +59,8 @@ in
   };
 
   nextcloud32 = generic {
-    version = "32.0.5";
-    hash = "sha256-jdC8j44tJi7a0RGX1KB695m1H+hy7i2SWf+hm0PlQ60=";
+    version = "32.0.6";
+    hash = "sha256-RLwz/A4xplC7UguxI8CqplGbf3uThhM9Vhred+U/cTA=";
     packages = nextcloud32Packages;
   };
 
