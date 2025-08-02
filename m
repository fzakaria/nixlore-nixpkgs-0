From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/59] libsForQt5.xwaylandvideobridge: drop
Date: Sat, 02 Aug 2025 07:02:45 +0000
Message-ID: <430298.patch.270bd9c48108@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/270bd9c48108b6088bc426d4ffef319cfa9609bb
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 5ae8023b6b20..c9486eacd3eb 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -306,8 +306,6 @@ makeScopeWithSplicing' {
         timed = callPackage ../applications/system/timed { };
 
         xp-pen-deco-01-v2-driver = callPackage ../os-specific/linux/xp-pen-drivers/deco-01-v2 { };
-
-        xwaylandvideobridge = callPackage ../tools/wayland/xwaylandvideobridge { };
       }
     ))
   );
