From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20261009101206 -> 20261021011254
Date: Thu, 22 Oct 2026 02:34:37 +0000
Message-ID: <577161.patch.c0ef8a1f497d@nixpkgs.nixlore.dev>
In-Reply-To: <577161@nixpkgs.nixlore.dev>
References: <577161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577161/commits/c0ef8a1f497d06dd7a934ff44e2e4ac995f6d4aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 3dd1eb6fae02..26b1cd7f9c47 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20261009101206";
+    version = "20261021011254";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-xP1aAamUrx05OiXYjOREkJQa2KP3+oULwyt+x201kgI=";
+      hash = "sha256-gkwielB8xTJWT6LWDOLYdB8u7TErU0TChORF1HCf7vE=";
     };
     vendorHash = "sha256-GwZTwdgAMGgsrpCzrqbaRjZEeDUPSHRwXHDaKDCu3Fw=";
     meta = {
