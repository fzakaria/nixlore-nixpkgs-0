From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud34: 34.0.6 -> 34.0.7
Date: Thu, 10 Dec 2026 16:00:00 +0000
Message-ID: <600394.patch.a7e79e5420e6@nixpkgs.nixlore.dev>
In-Reply-To: <600394@nixpkgs.nixlore.dev>
References: <600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600394/commits/a7e79e5420e6800a13844baa4d0d7b37d6f1dda0
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 999236556b35..d2d7a9dd79ce 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -68,8 +68,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.6";
-    hash = "sha256-Hs7eBue+iTiMjBF+srf+J6i1Fx0vWlfGvDJHKBpWY4k=";
+    version = "34.0.7";
+    hash = "sha256-d3Y2VR3TMYwL5bMGNXcKpMrJLRIrc+z78LcDz37GbC8=";
     packages = nextcloud34Packages;
   };
 
