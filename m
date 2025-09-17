From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.qmlbox2d: drop
Date: Wed, 17 Sep 2025 14:17:24 +0000
Message-ID: <443757.patch.6e3645cb5bda@nixpkgs.nixlore.dev>
In-Reply-To: <443757@nixpkgs.nixlore.dev>
References: <443757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443757/commits/6e3645cb5bda01c868f66c914764b9abd2f40f6c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has a Qt 6 version, and the Qt 5 version is unused in tree.
---
 pkgs/top-level/qt5-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d65f6c3da347..c10a087dc7ee 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -171,8 +171,6 @@ makeScopeWithSplicing' {
 
         qmltermwidget = callPackage ../development/libraries/qmltermwidget { };
 
-        qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
-
         qoauth = callPackage ../development/libraries/qoauth { };
 
         qt5ct = callPackage ../tools/misc/qt5ct { };
