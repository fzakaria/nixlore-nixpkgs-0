From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] octave: remove unused arguments
Date: Thu, 17 Sep 2026 12:05:44 +0000
Message-ID: <564194.patch.118b38039094@nixpkgs.nixlore.dev>
In-Reply-To: <564194@nixpkgs.nixlore.dev>
References: <564194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564194/commits/118b3803909461a377095c98a9723ea0507d752b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index aac3d80afcfe..d14246ef6df8 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -53,8 +53,6 @@
   # - Packages required for building extra packages.
   newScope,
   callPackage,
-  makeSetupHook,
-  makeWrapper,
   # - Build Octave Qt GUI:
   enableQt ? false,
   libsForQt5,
