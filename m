From: "Joseph Price" <joe@pricey.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud32: 33.0.4 -> 33.0.5
Date: Fri, 05 Jun 2026 13:12:58 +0000
Message-ID: <528416.patch.d0813d3cdb14@nixpkgs.nixlore.dev>
In-Reply-To: <528416@nixpkgs.nixlore.dev>
References: <528416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528416/commits/d0813d3cdb141d2ff5911b7a809e232eb5868214
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6e18333715c915fdf95646e6975bc12e838bdd8)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 9f88513d961b..34a708f9ef84 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -59,8 +59,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.4";
-    hash = "sha256-9LHNbdBSXGuoiPLMHw8fU3mdbRfLDXz2YFQuxMvNenI=";
+    version = "33.0.5";
+    hash = "sha256-7Ua5HY2k4fAjTQGIslvulEj6LzAYh+WygBPmtUfW3Mo=";
     packages = nextcloud33Packages;
   };
 
