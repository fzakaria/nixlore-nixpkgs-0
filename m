From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openrazer: drop notify2
Date: Mon, 07 Dec 2026 20:55:40 +0000
Message-ID: <598924.patch.5105a09f696a@nixpkgs.nixlore.dev>
In-Reply-To: <598924@nixpkgs.nixlore.dev>
References: <598924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598924/commits/5105a09f696aabb6438f0e97dd5a5e0a13619950
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was removed 2 years ago upstream
https://github.com/openrazer/openrazer/commit/c93c3cfe3dbda2c120ce455a43ee4395098f65e8

(cherry picked from commit 78a453fcd0ac68182505a934f96d7689ea8c2124)
---
 pkgs/development/python-modules/openrazer/daemon.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 92d240f46a63..81e34e52f00b 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -11,7 +11,6 @@
   setproctitle,
   setuptools,
   wrapGAppsNoGuiHook,
-  notify2,
   glib,
   libnotify,
 }:
@@ -56,7 +55,6 @@ buildPythonPackage (
       pygobject3
       pyudev
       setproctitle
-      notify2
       libnotify
     ];
 
