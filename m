From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/44] libsForQt5.knotifications: remove phonon, add libcanberra
Date: Sun, 26 Apr 2026 12:56:54 +0000
Message-ID: <513691.patch.9e73874a492f@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/9e73874a492f768054394dc60c4ab4042fd8e98c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drive-by fix.
---
 pkgs/development/libraries/kde-frameworks/knotifications.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/knotifications.nix b/pkgs/development/libraries/kde-frameworks/knotifications.nix
index 61e2dd02dc94..4aba212ab8e7 100644
--- a/pkgs/development/libraries/kde-frameworks/knotifications.nix
+++ b/pkgs/development/libraries/kde-frameworks/knotifications.nix
@@ -7,7 +7,7 @@
   kconfig,
   kcoreaddons,
   kwindowsystem,
-  phonon,
+  libcanberra,
   qttools,
   qtx11extras,
   qtmacextras,
@@ -25,7 +25,7 @@ mkDerivation {
     kconfig
     kcoreaddons
     kwindowsystem
-    phonon
+    libcanberra
     qtx11extras
     libdbusmenu-qt5
   ]
