From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pistol: 0.5.3 -> 0.6.0
Date: Sun, 11 Oct 2026 16:32:12 +0000
Message-ID: <572879.patch.535fe7acf3b4@nixpkgs.nixlore.dev>
In-Reply-To: <572879@nixpkgs.nixlore.dev>
References: <572879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572879/commits/535fe7acf3b4f06bbc6ab69ae716d8030de07c93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pistol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pistol/package.nix b/pkgs/by-name/pi/pistol/package.nix
index 3e9944a544e8..0dc0052c9a7f 100644
--- a/pkgs/by-name/pi/pistol/package.nix
+++ b/pkgs/by-name/pi/pistol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pistol";
-  version = "0.5.3";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "doronbehar";
     repo = "pistol";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-cL9hHehajqMIpdD10KYIbNkBt2fiRQkx81m9H3Yd1UY=";
+    sha256 = "sha256-8ZoGGb2/jfRpeEaSKZtPdd+vsTBSvtOQ2U5nBo1EyAs=";
   };
 
-  vendorHash = "sha256-+moQ3qZnWmmGpOXUxyBS3hIETK/ZtRwmvD2tXFf0A3o=";
+  vendorHash = "sha256-1+kt6SUqy/acMEJJhWjuC8nnU7UT/7BkmZ25prHpjnM=";
 
   doCheck = false;
 
