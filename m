From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torrserver: 150 -> 152
Date: Fri, 27 Nov 2026 12:53:56 +0000
Message-ID: <594087.patch.d435c348ee1b@nixpkgs.nixlore.dev>
In-Reply-To: <594087@nixpkgs.nixlore.dev>
References: <594087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594087/commits/d435c348ee1bdcb98309d07c5d1c789deb64efd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torrserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/torrserver/package.nix b/pkgs/by-name/to/torrserver/package.nix
index dd4237d01340..630cac801997 100644
--- a/pkgs/by-name/to/torrserver/package.nix
+++ b/pkgs/by-name/to/torrserver/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule rec {
   pname = "torrserver";
-  version = "150";
+  version = "152";
 
   src = fetchFromGitHub {
     owner = "YouROK";
     repo = "TorrServer";
     tag = "MatriX.${version}";
-    sha256 = "sha256-d/uRWZWCz5aQpSNHDJM1vnLtNxAY0AXUCITWFHg99H8=";
+    sha256 = "sha256-nHvsUtb9jxUVineFEAhtK/NlbbChf9oC+9JhNJcqd4k=";
   };
   vendorHash = "sha256-x67fp19mWBEQUcR+QWyP4MFNVzHqeM9P20xz+H687kM=";
 
