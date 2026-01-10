From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] team-list: disolve c3d2
Date: Sat, 10 Jan 2026 20:47:01 +0000
Message-ID: <478809.patch.2254b68c7fd8@nixpkgs.nixlore.dev>
In-Reply-To: <478809@nixpkgs.nixlore.dev>
References: <478809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478809/commits/2254b68c7fd89e86ccee499849be3aa7fc633fc0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 988469bd3ee6..b33dd2996ba4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -143,17 +143,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  c3d2 = {
-    members = [
-      astro
-      SuperSandro2000
-      revol-xut
-      oxapentane
-    ];
-    scope = "Maintain packages used in the C3D2 hackspace";
-    shortName = "c3d2";
-  };
-
   categorization = {
     github = "categorization";
   };
