From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jump: 0.51.0 -> 0.67.0
Date: Fri, 19 Dec 2025 02:58:07 +0000
Message-ID: <472256.patch.34b95124193c@nixpkgs.nixlore.dev>
In-Reply-To: <472256@nixpkgs.nixlore.dev>
References: <472256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472256/commits/34b95124193c744574792d37c18200533438a37c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/jump/package.nix b/pkgs/by-name/ju/jump/package.nix
index fee16aff1d27..ad72ac84ef26 100644
--- a/pkgs/by-name/ju/jump/package.nix
+++ b/pkgs/by-name/ju/jump/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule rec {
   pname = "jump";
-  version = "0.51.0";
+  version = "0.67.0";
 
   src = fetchFromGitHub {
     owner = "gsamokovarov";
     repo = "jump";
     rev = "v${version}";
-    hash = "sha256-nlCuotEiAX2+xx7T8jWZo2p4LNLhWXDdcU6DxJprgx0=";
+    hash = "sha256-/vMQIbpfnEzBhyCUgSd4XpeC9cEX/+AYIRDTOqgmCec=";
   };
 
   vendorHash = "sha256-nMUqZWdq//q/DNthvpKiYLq8f95O0QoItyX5w4vHzSA=";
