From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] enamlx: remove unnecessary explicit qt5 dependency
Date: Tue, 17 Mar 2026 08:11:48 +0000
Message-ID: <500663.patch.17166e997d5c@nixpkgs.nixlore.dev>
In-Reply-To: <500663@nixpkgs.nixlore.dev>
References: <500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500663/commits/17166e997d5ca493050ccb8eaa1e068e17d053c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 621b88630843aac61d1f7c0a79ec8e81724ae7a3)
---
 pkgs/development/python-modules/enamlx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/enamlx/default.nix b/pkgs/development/python-modules/enamlx/default.nix
index 4d0a7421af5d..c694361e8db6 100644
--- a/pkgs/development/python-modules/enamlx/default.nix
+++ b/pkgs/development/python-modules/enamlx/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   enaml,
   pyqtgraph,
-  pyqt5,
   pythonocc-core,
   typing-extensions,
 }:
@@ -25,7 +24,6 @@ buildPythonPackage rec {
     enaml
     # Until https://github.com/inkcut/inkcut/issues/105 perhaps
     pyqtgraph
-    pyqt5
     pythonocc-core
     typing-extensions
   ];
