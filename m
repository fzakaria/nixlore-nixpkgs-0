From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvtk: 0.37.0 -> 0.38.0
Date: Thu, 24 Sep 2026 12:53:27 +0000
Message-ID: <566499.patch.e8de2daec73b@nixpkgs.nixlore.dev>
In-Reply-To: <566499@nixpkgs.nixlore.dev>
References: <566499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566499/commits/e8de2daec73bd6f4b212e2ab47a77d303832d8db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csvtk/package.nix b/pkgs/by-name/cs/csvtk/package.nix
index dc7e47931040..0de727f67400 100644
--- a/pkgs/by-name/cs/csvtk/package.nix
+++ b/pkgs/by-name/cs/csvtk/package.nix
@@ -7,7 +7,7 @@
   buildPackages,
 }:
 let
-  version = "0.37.0";
+  version = "0.38.0";
 in
 buildGoModule {
   pname = "csvtk";
@@ -17,10 +17,10 @@ buildGoModule {
     owner = "shenwei356";
     repo = "csvtk";
     tag = "v${version}";
-    hash = "sha256-dpWxLOckdA0tNhSM8wGqBag/cXmMFhonybN+W1+KBXA=";
+    hash = "sha256-5ZuMT1JMABI2DLHZ3CbYrZEqQUM6fXie+faZ416iq2o=";
   };
 
-  vendorHash = "sha256-wi7WPwCg0MoNxgCLZO1UxG4M0g/Vo/GCiCGu8c5avyU=";
+  vendorHash = "sha256-Zo8S18Gfj0PSL/qSJvpluSpVtvvLBEOgCPUCt3jFO8s=";
 
   # stale upstream test: asserts byte length, but expr-lang now returns rune count
   checkFlags = [ "-skip=TestMutate3" ];
