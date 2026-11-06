From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dux-gop: 2.1.0 -> 2.1.1
Date: Fri, 06 Nov 2026 17:22:04 +0000
Message-ID: <584096.patch.48bec326c5f9@nixpkgs.nixlore.dev>
In-Reply-To: <584096@nixpkgs.nixlore.dev>
References: <584096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584096/commits/48bec326c5f93a85a43b08b7b19e26f41779db19
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-gop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-gop/package.nix b/pkgs/by-name/du/dux-gop/package.nix
index efc924964f28..b0fd4ee9045b 100644
--- a/pkgs/by-name/du/dux-gop/package.nix
+++ b/pkgs/by-name/du/dux-gop/package.nix
@@ -8,7 +8,7 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "dux-gop";
-  version = "2.1.0";
+  version = "2.1.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoLatestModule (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-gop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NydB/H7I0X7msjRcEqMrFqw+Q299iqOTMp70xySDc5g=";
+    hash = "sha256-cIgKTjylOaShxgTedHywHi4Sk3bzSrooY+E2grlK3WU=";
   };
 
   vendorHash = "sha256-ajtmBCQ4OdIpjOQeiL+hj3e6PL2Np4NLnMAcA1AsW/w=";
