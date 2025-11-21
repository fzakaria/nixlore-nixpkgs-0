From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud32: 32.0.1 -> 32.0.2
Date: Fri, 21 Nov 2025 15:51:04 +0000
Message-ID: <463789.patch.85e6cbc29c57@nixpkgs.nixlore.dev>
In-Reply-To: <463789@nixpkgs.nixlore.dev>
References: <463789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463789/commits/85e6cbc29c57626de6f67d96845d5640d2a2f0dc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f53d7f244b6619e177cee3b8b07055540fe5d73)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 29b93c5d7def..c8f4237f642a 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   nextcloud32 = generic {
-    version = "32.0.1";
-    hash = "sha256-WBCwbnVng4SXPY2GOH7jn0wIbXnfqS8V/LdDqro26qk=";
+    version = "32.0.2";
+    hash = "sha256-Fe3hmtiOxySDTfrX+uMGpy+TL9BC82szP+JBgVWpN8U=";
     packages = nextcloud32Packages;
   };
 
