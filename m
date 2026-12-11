From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud34: 34.0.6 -> 34.0.7
Date: Fri, 11 Dec 2026 08:07:58 +0000
Message-ID: <600673.patch.0565e50a7cdf@nixpkgs.nixlore.dev>
In-Reply-To: <600673@nixpkgs.nixlore.dev>
References: <600673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600673/commits/0565e50a7cdf2ba36e26b63353caf6e9533e9785
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7e79e5420e6800a13844baa4d0d7b37d6f1dda0)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index b15d54e00e67..9c6956f7f521 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -71,8 +71,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.6";
-    hash = "sha256-Hs7eBue+iTiMjBF+srf+J6i1Fx0vWlfGvDJHKBpWY4k=";
+    version = "34.0.7";
+    hash = "sha256-d3Y2VR3TMYwL5bMGNXcKpMrJLRIrc+z78LcDz37GbC8=";
     packages = nextcloud34Packages;
   };
 
