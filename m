From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] gfn-electron: pin electron_35
Date: Tue, 07 Oct 2025 16:55:05 +0000
Message-ID: <449567.patch.6b4d3921fde2@nixpkgs.nixlore.dev>
In-Reply-To: <449567@nixpkgs.nixlore.dev>
References: <449567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449567/commits/6b4d3921fde278731ad96aa34178146df59d44e1
X-GitHub-Login: stuct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build with newer releases of electron yet.

(cherry picked from commit 2a7784da9782c91aab0049d0f38130d448df0df3)
---
 pkgs/by-name/gf/gfn-electron/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfn-electron/package.nix b/pkgs/by-name/gf/gfn-electron/package.nix
index 576a87024575..ccddb1b12b05 100644
--- a/pkgs/by-name/gf/gfn-electron/package.nix
+++ b/pkgs/by-name/gf/gfn-electron/package.nix
@@ -2,12 +2,13 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  electron,
+  electron_35,
   nix-update-script,
   makeBinaryWrapper,
   python3,
 }:
 let
+  electron = electron_35;
   version = "2.2.0";
 in
 buildNpmPackage {
