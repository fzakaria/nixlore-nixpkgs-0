From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinniped: 0.47.0 -> 0.48.0
Date: Sat, 14 Nov 2026 14:19:08 +0000
Message-ID: <588191.patch.ee277dc8cfc5@nixpkgs.nixlore.dev>
In-Reply-To: <588191@nixpkgs.nixlore.dev>
References: <588191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588191/commits/ee277dc8cfc56193aae459ffb1087030e208da21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinniped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pinniped/package.nix b/pkgs/by-name/pi/pinniped/package.nix
index 1858c4a8d8e2..9950f1168093 100644
--- a/pkgs/by-name/pi/pinniped/package.nix
+++ b/pkgs/by-name/pi/pinniped/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "pinniped";
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "pinniped";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-lJEdVMLF3SlGsInTsAZgNTLiSp9MUqlUHzamBErT0S8=";
+    sha256 = "sha256-G+/whK/5vrFoYiOY1jvcpmxzM7LNDYSZpnurWL/RKuE=";
   };
 
   subPackages = "cmd/pinniped";
 
-  vendorHash = "sha256-goq0Tfj1P9/NuV3tFdP+u4jZQTDJj+LjHDuvJ7zlhUo=";
+  vendorHash = "sha256-xfObKFAacsaOgsOS3IKtdmfB1VUbOumbrlyWWKyxPKY=";
 
   ldflags = [
     "-s"
