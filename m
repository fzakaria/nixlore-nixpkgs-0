From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.17.3 -> 1.17.4
Date: Thu, 15 Oct 2026 00:14:29 +0000
Message-ID: <574201.patch.61c229e7bd1c@nixpkgs.nixlore.dev>
In-Reply-To: <574201@nixpkgs.nixlore.dev>
References: <574201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574201/commits/61c229e7bd1c16132693b27a02beec154d34e84c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
index d5b2a21d6e86..8e6ae30827a7 100644
--- a/pkgs/by-name/go/gopass/package.nix
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.17.3";
+  version = "1.17.4";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,10 +39,10 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UlnibTEge5eCW7PZqQBWlZUaaYtNLKywbyacTs/Af/M=";
+    hash = "sha256-HjCDjj2av2Uw8zQVEWxu/Wa8/s9Jy9yfl3lVneQs88o=";
   };
 
-  vendorHash = "sha256-2J0/eyEhMsDCXmRCeQx3vMZZc+1T2oz8p0y2Csv7VU4=";
+  vendorHash = "sha256-Rn04iPVok88sr+tQZT6B0oWftpi7J7aWHaC+wGp2JK4=";
 
   subPackages = [ "." ];
 
