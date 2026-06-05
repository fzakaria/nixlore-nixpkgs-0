From: "Joseph Price" <joe@pricey.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud32: 32.0.10 -> 32.0.11
Date: Fri, 05 Jun 2026 13:12:21 +0000
Message-ID: <528415.patch.9fab8a8cf41a@nixpkgs.nixlore.dev>
In-Reply-To: <528415@nixpkgs.nixlore.dev>
References: <528415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528415/commits/9fab8a8cf41a6b96aaadce1f53efdfd43edc49f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30a9824bb062253790fb51a2a93d10dc0dc40521)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index fcc3fdc9bb5c..68a187e8f640 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -61,8 +61,8 @@ in
   };
 
   nextcloud32 = generic {
-    version = "32.0.10";
-    hash = "sha256-D/zIqDOIJezowzco7gzaTvjquI6Pu80Z9IsE4t0KNXo=";
+    version = "32.0.11";
+    hash = "sha256-vvIY5Yeczhy/0Q0gfVG1iiYPGQ1U/VcZkx7coMWdRiQ=";
     packages = nextcloud32Packages;
   };
 
