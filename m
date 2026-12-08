From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tusd: 2.10.2 -> 2.10.4
Date: Tue, 08 Dec 2026 20:47:28 +0000
Message-ID: <599564.patch.8089fdc8f43e@nixpkgs.nixlore.dev>
In-Reply-To: <599564@nixpkgs.nixlore.dev>
References: <599564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599564/commits/8089fdc8f43ea9167485cf28f2bf424f2c8b128c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ffb8d0489056903a4f239aff847af76e6745585)
---
 pkgs/by-name/tu/tusd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index 127574a97a2d..3dac84fcb29f 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tusd";
-  version = "2.10.2";
+  version = "2.10.4";
 
   src = fetchFromGitHub {
     owner = "tus";
     repo = "tusd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fE8r9KqHNgP51F+RMUO0k5P5jSXnd3eVRYGPLa+IvJM=";
+    hash = "sha256-5CoxvgzKKYz7T6fq5ShgzSd0gFliBKfRuLwHtHCc09M=";
   };
 
-  vendorHash = "sha256-xH1y6IaEz2Np0d27Yu92h9Y/IsUroVwLky/wWf0QKvY=";
+  vendorHash = "sha256-scXn13VXDWQPPAzEPnF6l/xPOA4Rz1Wc9+zxkVfMgqM=";
 
   ldflags = [
     "-X github.com/tus/tusd/v2/cmd/tusd/cli.VersionName=v${finalAttrs.version}"
