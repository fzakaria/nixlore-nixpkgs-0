From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] video-compare: 20261004 -> 20261123
Date: Sun, 22 Nov 2026 14:32:05 +0000
Message-ID: <591750.patch.4db46417c50b@nixpkgs.nixlore.dev>
In-Reply-To: <591750@nixpkgs.nixlore.dev>
References: <591750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591750/commits/4db46417c50b673041e5d42ff700375d21d8fdf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/video-compare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
index 6e4379552196..f878cffcc256 100644
--- a/pkgs/by-name/vi/video-compare/package.nix
+++ b/pkgs/by-name/vi/video-compare/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "video-compare";
-  version = "20261004";
+  version = "20261123";
 
   src = fetchFromGitHub {
     owner = "pixop";
     repo = "video-compare";
     tag = finalAttrs.version;
-    hash = "sha256-WeZDRVNEaa6A+TulOiHa7dQak2WTTNPT8TQPiG+fxQw=";
+    hash = "sha256-v0VH1sVvesVQ27UsB4JcUAc6zmRrfoKL6FOJFw1RW0I=";
   };
 
   postPatch = ''
