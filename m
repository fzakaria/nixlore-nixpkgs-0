From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsForQt5.knotifications: drop optional `libdbusmenu` dependency
Date: Wed, 17 Sep 2025 13:39:14 +0000
Message-ID: <443745.patch.2892e0cfe300@nixpkgs.nixlore.dev>
In-Reply-To: <443745@nixpkgs.nixlore.dev>
References: <443745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443745/commits/2892e0cfe3002999b8de93d975c808ffab533123
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K900 tells me this is not used for anything very relevant and I am
innocently trusting that. LXQt have their own fork.
---
 pkgs/development/libraries/kde-frameworks/knotifications.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/knotifications.nix b/pkgs/development/libraries/kde-frameworks/knotifications.nix
index 7374a8f9d501..14dd47e4af4f 100644
--- a/pkgs/development/libraries/kde-frameworks/knotifications.nix
+++ b/pkgs/development/libraries/kde-frameworks/knotifications.nix
@@ -7,7 +7,6 @@
   kconfig,
   kcoreaddons,
   kwindowsystem,
-  libdbusmenu,
   phonon,
   qttools,
   qtx11extras,
@@ -25,7 +24,6 @@ mkDerivation {
     kconfig
     kcoreaddons
     kwindowsystem
-    libdbusmenu
     phonon
     qtx11extras
   ]
