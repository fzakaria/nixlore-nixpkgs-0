From: "lunar-seal" <lunar-seal@ff15.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seaweedfs: 4.48 -> 4.53
Date: Wed, 11 Nov 2026 08:40:21 +0000
Message-ID: <586618.patch.425c7ff79a86@nixpkgs.nixlore.dev>
In-Reply-To: <586618@nixpkgs.nixlore.dev>
References: <586618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586618/commits/425c7ff79a86bcf5802ef65fe47f76242b704cf7
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/seaweedfs/seaweedfs/compare/4.48...4.53
---
 pkgs/by-name/se/seaweedfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index c7831560491c..630f02b0713d 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "4.48";
+  version = "4.53";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
       popd
     '';
-    hash = "sha256-c+VIgtFZTYn0aeBtx6mc9HAyQhJD/ZzQCpvDYUiFjsI=";
+    hash = "sha256-h/51Wuo8Fn+O4EpXqdYOLkMBQJPjE37Lzz4LJ71mfNw=";
   };
 
-  vendorHash = "sha256-h+M0+RBqYTOUj4ALBxQyAEJkgFnaZrBbptCYqaUJYic=";
+  vendorHash = "sha256-KhnPbaCGdCV8OmhEZBTiaAPp8DTJyPcuDfAuKzYpa/0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
