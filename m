From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud32: 32.0.3 -> 32.0.5
Date: Sat, 17 Jan 2026 10:51:17 +0000
Message-ID: <480985.patch.ccd44ddcc653@nixpkgs.nixlore.dev>
In-Reply-To: <480985@nixpkgs.nixlore.dev>
References: <480985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480985/commits/ccd44ddcc65322777fe093cdbae46d04afc54b9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b68b8f24df01f52064c61048e954cd8137aabc64)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index b92d824fad91..be82ae1d9227 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   nextcloud32 = generic {
-    version = "32.0.3";
-    hash = "sha256-m3GslskQtKNQ2Ya9OpLqBvAqFh+lhjNLVth9isr8YtQ=";
+    version = "32.0.5";
+    hash = "sha256-jdC8j44tJi7a0RGX1KB695m1H+hy7i2SWf+hm0PlQ60=";
     packages = nextcloud32Packages;
   };
 
