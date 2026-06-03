From: "Joseph Price" <joe@pricey.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud32: 33.0.4 -> 33.0.5
Date: Wed, 03 Jun 2026 21:09:35 +0000
Message-ID: <527740.patch.d6e18333715c@nixpkgs.nixlore.dev>
In-Reply-To: <527740@nixpkgs.nixlore.dev>
References: <527740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527740/commits/d6e18333715c915fdf95646e6975bc12e838bdd8
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
