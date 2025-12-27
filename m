From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subsurface: 6.0.5436 -> 6.0.5504
Date: Sat, 27 Dec 2025 19:26:53 +0000
Message-ID: <474618.patch.02bed6f91d44@nixpkgs.nixlore.dev>
In-Reply-To: <474618@nixpkgs.nixlore.dev>
References: <474618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474618/commits/02bed6f91d44d88bbb5729d809a69b5ee8922700
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 86d212de8c23..a2014e91f357 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -30,14 +30,14 @@
 }:
 
 let
-  version = "6.0.5436";
+  version = "6.0.5504";
 
   subsurfaceSrc = (
     fetchFromGitHub {
       owner = "Subsurface";
       repo = "subsurface";
-      rev = "2d3f73c2e1dd5d1f42419708866e40d973989d24";
-      hash = "sha256-dB7KKXbQOmyzlzAKDlFTGJDa/XIKQeKsiCt+dPeP9EU=";
+      rev = "28ad7132d2283a3fc06872de6526bc19c077d203";
+      hash = "sha256-PQwBfm4oPGLU1HRFIcbgTYOYLeVhmEBgN5U8fnUMMlQ=";
       fetchSubmodules = true;
     }
   );
