From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5: drop unused references to llvmPackages_19 and gcc14Stdenv
Date: Wed, 02 Sep 2026 04:55:22 +0000
Message-ID: <559000.patch.96fe9076bf62@nixpkgs.nixlore.dev>
In-Reply-To: <559000@nixpkgs.nixlore.dev>
References: <559000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559000/commits/96fe9076bf627a7cb54c924364f3f794601a0b26
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as we can tell, 448531580f8771c40b0dffbfdcd24a18166cd346 removed
the only user of these.
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 735afc3c5146..5ef17e29aa22 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -11,14 +11,12 @@
   lib,
   stdenv,
   callPackages,
-  gcc14Stdenv,
   fetchurl,
   fetchgit,
   fetchpatch,
   fetchFromGitHub,
   makeSetupHook,
   python3,
-  llvmPackages_19,
   darwin,
 
   # options
