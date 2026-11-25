From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 160.0-1 -> 160.0.1-1
Date: Wed, 25 Nov 2026 10:04:43 +0000
Message-ID: <592966.patch.9493ce63f31a@nixpkgs.nixlore.dev>
In-Reply-To: <592966@nixpkgs.nixlore.dev>
References: <592966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592966/commits/9493ce63f31a275cfb557ca47f2932f6c38cfbba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56dfc67a8be8da79a3583ff0c75b3b14c8858b45)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 2ec95bec7aa5..5ec5dded23bc 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "160.0-1";
+  version = "160.0.1-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-fHUdTSefBaJRQphZmtPEPU6F3QEa0uzAcxnFqMNKcuU=";
-        aarch64-linux = "sha256-w52FHZMKWyA57Dnp67vTZFAmH2RWhn1Q7/C84btKOgg=";
+        x86_64-linux = "sha256-B6tPxz9AF2SJDrXIfde1gVx3g7HHN46nicoTMNNiIJs=";
+        aarch64-linux = "sha256-VImbbVjZvHnRo/kr8+D64/mvlk4lazaiAcs2Nm0Vggo=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
