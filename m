From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud33: 33.0.9 -> 33.0.10
Date: Thu, 15 Oct 2026 21:05:43 +0000
Message-ID: <574606.patch.c8ceee92cf91@nixpkgs.nixlore.dev>
In-Reply-To: <574606@nixpkgs.nixlore.dev>
References: <574606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574606/commits/c8ceee92cf91b7561d135adbc7397342972e60b0
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d354323ee8ecdc289e6b7120331a3e9a730297f)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index dd04f229795a..dd894998945d 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.9";
-    hash = "sha256-8zHBBB0CfmWIUm0qAM5CvHCpYi6rWHHAvpF3JSz3dCM=";
+    version = "33.0.10";
+    hash = "sha256-QnEQuW/YWA2P6yOkCkHQBlfpdflF4ISEhaaibXd9fK4=";
     packages = nextcloud33Packages;
   };
 
