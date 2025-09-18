From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stern: 1.32.0 -> 1.33.0
Date: Thu, 18 Sep 2025 05:42:37 +0000
Message-ID: <443951.patch.9f8b795dd995@nixpkgs.nixlore.dev>
In-Reply-To: <443951@nixpkgs.nixlore.dev>
References: <443951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443951/commits/9f8b795dd9956334210826a24c3361466e566e56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stern/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stern/package.nix b/pkgs/by-name/st/stern/package.nix
index 361905275897..ee4f18306b2a 100644
--- a/pkgs/by-name/st/stern/package.nix
+++ b/pkgs/by-name/st/stern/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "stern";
-  version = "1.32.0";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "stern";
     repo = "stern";
     rev = "v${version}";
-    hash = "sha256-1yueWGyVM9pDnKjdCq6MHZdOzYessPTKs9xq1ganDf0=";
+    hash = "sha256-JMtdjsXUOf75Djva0qdHUGM16OuWoTLjshDz4LAfllQ=";
   };
 
-  vendorHash = "sha256-pIjDx/6n2Vw8f2puQAbI+Bl5dwQp2GF0ie4ToSIguts=";
+  vendorHash = "sha256-xDkYW542V2M9CvjNBFojRw4KAhcxvlBPVJCndlF+MKw=";
 
   subPackages = [ "." ];
 
