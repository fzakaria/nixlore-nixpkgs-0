From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: 1.2.2 -> 1.3.0
Date: Thu, 27 Nov 2025 07:35:56 +0000
Message-ID: <465518.patch.54bd65e7fc72@nixpkgs.nixlore.dev>
In-Reply-To: <465518@nixpkgs.nixlore.dev>
References: <465518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465518/commits/54bd65e7fc7216f7a06916b0f99a4533082a9672
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5724ce8d6b65f246ea25e761379dccf447de9a4)
---
 pkgs/by-name/on/onedrivegui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index 19439825a509..5fb289db7f84 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  version = "1.2.2";
+  version = "1.3.0";
 
   setupPy = writeText "setup.py" ''
     from setuptools import setup
@@ -36,7 +36,7 @@ python3Packages.buildPythonApplication rec {
     owner = "bpozdena";
     repo = "OneDriveGUI";
     tag = "v${version}";
-    hash = "sha256-B563G4MfP0mjOyy9O3Iw5KSNB3PtRU7YViOT7trxTtg=";
+    hash = "sha256-Y2+5f8/v4SPO6uUnjVTaHrHcGGPEhzm2WExJvmF9M1A=";
   };
 
   build-system = with python3Packages; [
