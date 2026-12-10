From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud34: 34.0.6 -> 34.0.7
Date: Thu, 10 Dec 2026 20:16:38 +0000
Message-ID: <600484.patch.8331017adb70@nixpkgs.nixlore.dev>
In-Reply-To: <600484@nixpkgs.nixlore.dev>
References: <600484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600484/commits/8331017adb70f023a6e45bacb2ab354a646e5c9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7e79e5420e6800a13844baa4d0d7b37d6f1dda0)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 2a2634980638..42a483cc126e 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -61,8 +61,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.6";
-    hash = "sha256-Hs7eBue+iTiMjBF+srf+J6i1Fx0vWlfGvDJHKBpWY4k=";
+    version = "34.0.7";
+    hash = "sha256-d3Y2VR3TMYwL5bMGNXcKpMrJLRIrc+z78LcDz37GbC8=";
     packages = nextcloud34Packages;
   };
 
