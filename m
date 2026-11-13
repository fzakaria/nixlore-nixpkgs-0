From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud35: 35.0.2 -> 35.0.3
Date: Fri, 13 Nov 2026 21:49:28 +0000
Message-ID: <587859.patch.0fe8b6f61c1e@nixpkgs.nixlore.dev>
In-Reply-To: <587859@nixpkgs.nixlore.dev>
References: <587859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587859/commits/0fe8b6f61c1ea9445049b032458f3c1a95061a30
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05aba87c141ecd207ae270878f9bd20589a20f62)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 73fb2ecb7a49..b48df20e9e02 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -77,8 +77,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.2";
-    hash = "sha256-38eVXq7FYh3pDgMdEPdgBhc7Pz4x1dbhdIIdHaFPFi0=";
+    version = "35.0.3";
+    hash = "sha256-WEAUQM6Bt/jURajCqAJ1crYW74NZL5axIf0V7Ioa7TU=";
     packages = nextcloud35Packages;
   };
 
