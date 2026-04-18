From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.polkit-qt-1: 0.200.0 -> 0.201.1
Date: Sat, 18 Apr 2026 22:19:21 +0000
Message-ID: <511248.patch.484ac31d8d0b@nixpkgs.nixlore.dev>
In-Reply-To: <511248@nixpkgs.nixlore.dev>
References: <511248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511248/commits/484ac31d8d0bd875e8571bff1860d931fda9c85d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/polkit-qt-1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/polkit-qt-1/default.nix b/pkgs/kde/misc/polkit-qt-1/default.nix
index 78ce60455d09..3d11c53dc818 100644
--- a/pkgs/kde/misc/polkit-qt-1/default.nix
+++ b/pkgs/kde/misc/polkit-qt-1/default.nix
@@ -8,11 +8,11 @@
 }:
 mkKdeDerivation rec {
   pname = "polkit-qt-1";
-  version = "0.200.0";
+  version = "0.201.1";
 
   src = fetchurl {
     url = "mirror://kde/stable/polkit-qt-1/polkit-qt-1-${version}.tar.xz";
-    sha256 = "sha256-XTthHAYtK3apN1C7EMkHv9IdH/CNChXcLPY+J44Wd/s=";
+    sha256 = "sha256-ldjiyuUwxUbZQ3RZ3rihvqONVy8Pl3LMKGDcFDY38lY=";
   };
 
   patches = [ ./full-paths.patch ];
