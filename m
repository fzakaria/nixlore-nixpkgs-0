From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock-playerctl-module: 4.0.0 -> 5.0.0
Date: Wed, 28 Oct 2026 01:39:35 +0000
Message-ID: <579889.patch.2a193dd01a8d@nixpkgs.nixlore.dev>
In-Reply-To: <579889@nixpkgs.nixlore.dev>
References: <579889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579889/commits/2a193dd01a8d89dcb27666f6af05845c733b1580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock-playerctl-module/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
index 847f17305747..5af18307e2b3 100644
--- a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-playerctl-module";
-  version = "4.0.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
     repo = "gtklock-playerctl-module";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YlnZxp06Bb8eIgZhCvbiX6jgnNuGoSv4wx0N4AD1V7o=";
+    hash = "sha256-eTCeLIwpyURHoJ7VPDv6uMuDXbs5bS0ZGWnQ0i3SgA0=";
   };
 
   nativeBuildInputs = [
