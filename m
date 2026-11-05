From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvtk: 0.38.0 -> 0.39.0
Date: Thu, 05 Nov 2026 06:51:34 +0000
Message-ID: <583487.patch.a80fdb081a22@nixpkgs.nixlore.dev>
In-Reply-To: <583487@nixpkgs.nixlore.dev>
References: <583487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583487/commits/a80fdb081a22b0f253ae06e3436bafd333e64d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvtk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csvtk/package.nix b/pkgs/by-name/cs/csvtk/package.nix
index 0de727f67400..1dac3ee21739 100644
--- a/pkgs/by-name/cs/csvtk/package.nix
+++ b/pkgs/by-name/cs/csvtk/package.nix
@@ -7,7 +7,7 @@
   buildPackages,
 }:
 let
-  version = "0.38.0";
+  version = "0.39.0";
 in
 buildGoModule {
   pname = "csvtk";
@@ -17,10 +17,10 @@ buildGoModule {
     owner = "shenwei356";
     repo = "csvtk";
     tag = "v${version}";
-    hash = "sha256-5ZuMT1JMABI2DLHZ3CbYrZEqQUM6fXie+faZ416iq2o=";
+    hash = "sha256-N9zbcSTeIZEmyjCBXNQ8VX7zQP1QGuyG4BpZk8+nvQk=";
   };
 
-  vendorHash = "sha256-Zo8S18Gfj0PSL/qSJvpluSpVtvvLBEOgCPUCt3jFO8s=";
+  vendorHash = "sha256-yzgjDmk9e6uPwttMdOppJk6vSQqmjiqmhHKZGMlpFzo=";
 
   # stale upstream test: asserts byte length, but expr-lang now returns rune count
   checkFlags = [ "-skip=TestMutate3" ];
