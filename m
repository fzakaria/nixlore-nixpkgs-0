From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingtunnel: 3.0 -> 3.1
Date: Thu, 05 Nov 2026 23:14:03 +0000
Message-ID: <583815.patch.19d48bcdf657@nixpkgs.nixlore.dev>
In-Reply-To: <583815@nixpkgs.nixlore.dev>
References: <583815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583815/commits/19d48bcdf6578080a91a1ae6cb85caad9873c9dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index d11dc2d37398..26ee218f33d4 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pingtunnel";
-  version = "3.0";
+  version = "3.1";
 
   src = fetchFromGitHub {
     owner = "esrrhs";
     repo = "pingtunnel";
     rev = finalAttrs.version;
-    hash = "sha256-CxRB/RXRA2SkwvnywAgta36TPdUogLS/O93e34IVHK4=";
+    hash = "sha256-epqj2BBGFLOR1vej0V0SqeoQKH1JTd+qj0EV/uixO20=";
   };
 
-  vendorHash = "sha256-XC55zV7HTro9kJummsuEbMzFwyV/udbgVCQGa3A9ILU=";
+  vendorHash = "sha256-VZWDjZ8JB1Ao7SeqD/W/Bol/YXJd5N4Iy6A4jCt4p2U=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
