From: "Joseph Price" <joe@pricey.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud32: 32.0.10 -> 32.0.11
Date: Wed, 03 Jun 2026 21:09:33 +0000
Message-ID: <527740.patch.30a9824bb062@nixpkgs.nixlore.dev>
In-Reply-To: <527740@nixpkgs.nixlore.dev>
References: <527740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527740/commits/30a9824bb062253790fb51a2a93d10dc0dc40521
X-GitHub-Login: JoePricey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 378af0d8b265..9f88513d961b 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -53,8 +53,8 @@ let
 in
 {
   nextcloud32 = generic {
-    version = "32.0.10";
-    hash = "sha256-D/zIqDOIJezowzco7gzaTvjquI6Pu80Z9IsE4t0KNXo=";
+    version = "32.0.11";
+    hash = "sha256-vvIY5Yeczhy/0Q0gfVG1iiYPGQ1U/VcZkx7coMWdRiQ=";
     packages = nextcloud32Packages;
   };
 
