From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kargo: 1.7.5 -> 1.7.9
Date: Thu, 12 Mar 2026 02:08:52 +0000
Message-ID: <499122.patch.6767491d1ceb@nixpkgs.nixlore.dev>
In-Reply-To: <499122@nixpkgs.nixlore.dev>
References: <499122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499122/commits/6767491d1cebb11d0635df78da153dd941e07984
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Unstable has advanced to version with breaking changes
---
 pkgs/by-name/ka/kargo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kargo/package.nix b/pkgs/by-name/ka/kargo/package.nix
index a13234482fc6..30a7d3a2922c 100644
--- a/pkgs/by-name/ka/kargo/package.nix
+++ b/pkgs/by-name/ka/kargo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "kargo";
-  version = "1.7.5";
+  version = "1.7.9";
 
   src = fetchFromGitHub {
     owner = "akuity";
     repo = "kargo";
     tag = "v${version}";
-    hash = "sha256-HYTtZ2+eZ5DXXif26t7Q9RnsIRhIxJ88YZHQFNN22Vo=";
+    hash = "sha256-MGnBxpArGMFvMSGOmUJs9PMPIzvPUqUfsvSPJDAQcMA=";
   };
 
-  vendorHash = "sha256-zo3aEs0xrWbjj5nCtZ1GEfAYXy2cnaUCUbN5bjYFZ+Y=";
+  vendorHash = "sha256-0/gJb5bYKrOJyp2Fg1OHCS8MEsdpT4Fn4kbSCJODXD4=";
 
   subPackages = [ "cmd/cli" ];
 
