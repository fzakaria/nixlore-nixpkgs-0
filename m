From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 159.0-1 -> 160.0-1
Date: Wed, 11 Nov 2026 06:59:41 +0000
Message-ID: <586586.patch.39ce65c4ea6e@nixpkgs.nixlore.dev>
In-Reply-To: <586586@nixpkgs.nixlore.dev>
References: <586586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586586/commits/39ce65c4ea6e9f39dd26c4c21c4dc9367e8e0019
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index b948b1a9ba11..4e03ceec4701 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "159.0-1";
+  version = "160.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-p5ajyA4MVlBIeWo0K46vTRKGCBGcdEfEPstUVcYy9Jw=";
-        aarch64-linux = "sha256-vwocJ1HGrBDCB3sOCcpPw81uCTbCXbHI9ZGz9zYgb1U=";
+        x86_64-linux = "sha256-fHUdTSefBaJRQphZmtPEPU6F3QEa0uzAcxnFqMNKcuU=";
+        aarch64-linux = "sha256-w52FHZMKWyA57Dnp67vTZFAmH2RWhn1Q7/C84btKOgg=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
