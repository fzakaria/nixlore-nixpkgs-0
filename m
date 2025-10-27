From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud32: 32.0.0 -> 32.0.1
Date: Mon, 27 Oct 2025 10:44:10 +0000
Message-ID: <456156.patch.30a49efc0c40@nixpkgs.nixlore.dev>
In-Reply-To: <456156@nixpkgs.nixlore.dev>
References: <456156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456156/commits/30a49efc0c40c1710960d81695f5173dba4fd77c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43cbf6939a8ff9645e9857868a80b5089eb07fc9)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index e3d7d4f5eb1d..58f663ef50ca 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   nextcloud32 = generic {
-    version = "32.0.0";
-    hash = "sha256-V0SNVdm4cQLxfDY0cyA0ahslj2AXxjuVjHie/ULjRaM=";
+    version = "32.0.1";
+    hash = "sha256-WBCwbnVng4SXPY2GOH7jn0wIbXnfqS8V/LdDqro26qk=";
     packages = nextcloud32Packages;
   };
 
