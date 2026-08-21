From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron{,-bin,-chromedriver}: 41 -> 43
Date: Fri, 21 Aug 2026 15:00:37 +0000
Message-ID: <555088.patch.ff64c6f38f72@nixpkgs.nixlore.dev>
In-Reply-To: <555088@nixpkgs.nixlore.dev>
References: <555088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555088/commits/ff64c6f38f7221f948858366d9ae5f3e2d95d9f3
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the default electron version to electron_43. electron_41 will be EOL on 2026-08-25.

(cherry picked from commit ec42ba605327c3a60c7189bab8233f691e6a82e4)
---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47eb955a7d66..4b65388b9af7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5175,9 +5175,9 @@ with pkgs;
     electron_42
     electron_43
     ;
-  electron = electron_41;
-  electron-bin = electron_41-bin;
-  electron-chromedriver = electron-chromedriver_41;
+  electron = electron_43;
+  electron-bin = electron_43-bin;
+  electron-chromedriver = electron-chromedriver_43;
 
   autoconf = callPackage ../development/tools/misc/autoconf { };
   autoconf269 = callPackage ../development/tools/misc/autoconf/2.69.nix { };
