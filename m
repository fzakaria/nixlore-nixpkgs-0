From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: 6.0.5414 -> 6.0.5436
Date: Wed, 17 Sep 2025 02:44:23 +0000
Message-ID: <443640.patch.9a5dce854e40@nixpkgs.nixlore.dev>
In-Reply-To: <443640@nixpkgs.nixlore.dev>
References: <443640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443640/commits/9a5dce854e4031df4f7d567f732231550cb6a6c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index e00880a2ef9c..1d169501e94a 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -30,14 +30,14 @@
 }:
 
 let
-  version = "6.0.5414";
+  version = "6.0.5436";
 
   subsurfaceSrc = (
     fetchFromGitHub {
       owner = "Subsurface";
       repo = "subsurface";
-      rev = "528bc9785d53a485bf38270687abfe239060a8af";
-      hash = "sha256-TtqT+H/kvyP7LXrDv/pwPxmZcTCsmzuqS3/IJmBAdRY=";
+      rev = "2d3f73c2e1dd5d1f42419708866e40d973989d24";
+      hash = "sha256-dB7KKXbQOmyzlzAKDlFTGJDa/XIKQeKsiCt+dPeP9EU=";
       fetchSubmodules = true;
     }
   );
