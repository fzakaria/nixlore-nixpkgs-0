From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qalculate-qt: remove intltool
Date: Mon, 19 Jan 2026 16:36:59 +0000
Message-ID: <481686.patch.7ee6e842a0f6@nixpkgs.nixlore.dev>
In-Reply-To: <481686@nixpkgs.nixlore.dev>
References: <481686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481686/commits/7ee6e842a0f6b810e7c5ff1f778c10b199cfa4e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed since a long time now probably. GitHub search in repository
lists only this commit:

https://github.com/Qalculate/qalculate-qt/commit/b3bb8a2d042f401ab26f63e60b2e287da47124ec

Which is irrelevant for us.
---
 pkgs/by-name/qa/qalculate-qt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qa/qalculate-qt/package.nix b/pkgs/by-name/qa/qalculate-qt/package.nix
index 9e2c4b24d028..d042807c9540 100644
--- a/pkgs/by-name/qa/qalculate-qt/package.nix
+++ b/pkgs/by-name/qa/qalculate-qt/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  intltool,
   pkg-config,
   qt6,
   libqalculate,
@@ -21,7 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = with qt6; [
     qmake
-    intltool
     pkg-config
     qttools
     wrapQtAppsHook
