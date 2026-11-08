From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock-playerctl-module: 5.0.0 -> 5.0.2
Date: Sun, 08 Nov 2026 19:27:12 +0000
Message-ID: <585068.patch.9161a7004e80@nixpkgs.nixlore.dev>
In-Reply-To: <585068@nixpkgs.nixlore.dev>
References: <585068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585068/commits/9161a7004e808a8a6ca4813fec4f4559e8d50e54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock-playerctl-module/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
index 5af18307e2b3..66ba5554ae3d 100644
--- a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-playerctl-module";
-  version = "5.0.0";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
     repo = "gtklock-playerctl-module";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eTCeLIwpyURHoJ7VPDv6uMuDXbs5bS0ZGWnQ0i3SgA0=";
+    hash = "sha256-+O3sZR0BA/EU5yFss0iDT+r6j7Zz4nKJdfymOE/nudg=";
   };
 
   nativeBuildInputs = [
