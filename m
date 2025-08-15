From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xfce.xfce4-screensaver: 4.20.0 -> 4.20.1
Date: Fri, 15 Aug 2025 15:50:04 +0000
Message-ID: <434007.patch.6a94a452be13@nixpkgs.nixlore.dev>
In-Reply-To: <434007@nixpkgs.nixlore.dev>
References: <434007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434007/commits/6a94a452be13b51b2d7de863efb8398a98722f83
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-screensaver/-/compare/xfce4-screensaver-4.20.0...xfce4-screensaver-4.20.1
---
 pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
index abda11fd84cf..fb60ab05a706 100644
--- a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
@@ -35,14 +35,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-screensaver";
-  version = "4.20.0";
+  version = "4.20.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-screensaver";
     tag = "xfce4-screensaver-${finalAttrs.version}";
-    hash = "sha256-Pt7Rl+WlR2D4KC6GTXjQhs3yirrUgUG5XkKXnyaJZbo=";
+    hash = "sha256-FdO6fZTKBPjncjBBe2rK5DSfVLHTRFpo9NtgZ5nFgRU=";
   };
 
   strictDeps = true;
