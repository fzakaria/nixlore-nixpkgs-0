From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mynewt-newt: 1.10.0 -> 1.15.0
Date: Tue, 19 May 2026 16:54:57 +0000
Message-ID: <522001.patch.1c3fd287c1f7@nixpkgs.nixlore.dev>
In-Reply-To: <522001@nixpkgs.nixlore.dev>
References: <522001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522001/commits/1c3fd287c1f7d3b08e75b877a805e3009812ed8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mynewt-newt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mynewt-newt/package.nix b/pkgs/by-name/my/mynewt-newt/package.nix
index c60d6177814b..1c3f13521dd1 100644
--- a/pkgs/by-name/my/mynewt-newt/package.nix
+++ b/pkgs/by-name/my/mynewt-newt/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "mynewt-newt";
-  version = "1.10.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "mynewt-newt";
     rev = "mynewt_${builtins.replaceStrings [ "." ] [ "_" ] version}_tag";
-    sha256 = "sha256-HWZDs4kYWveEqzPRNGNbghc1Yg6hy/Pq3eU5jW8WdHc=";
+    sha256 = "sha256-LHknQC9exvt11qLDvHGangXUVdq5WUHQwm4X9p/yAzA=";
   };
 
-  vendorHash = "sha256-/LK+NSs7YZkw6TRvBQcn6/SszIwAfXN0rt2AKSBV7CE=";
+  vendorHash = "sha256-xv2z22YFbeQeek6IQkhGp+3AqYjmbKDszVHqvEGD9XY=";
 
   doCheck = false;
 
