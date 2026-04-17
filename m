From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-conventional-commits: 2.7.2 -> 2.9.0
Date: Fri, 17 Apr 2026 17:39:14 +0000
Message-ID: <510970.patch.e427fd538ebf@nixpkgs.nixlore.dev>
In-Reply-To: <510970@nixpkgs.nixlore.dev>
References: <510970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510970/commits/e427fd538ebf499e9983f04494233244a776b04a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-conventional-commits/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
index d4191bd7715c..f0f761097d35 100644
--- a/pkgs/by-name/gi/git-conventional-commits/package.nix
+++ b/pkgs/by-name/gi/git-conventional-commits/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "2.7.2";
+  version = "2.9.0";
 in
 buildNpmPackage {
   pname = "git-conventional-commits";
@@ -17,10 +17,10 @@ buildNpmPackage {
     owner = "qoomon";
     repo = "git-conventional-commits";
     tag = "v${version}";
-    hash = "sha256-3X5AnpIzqszKjMqFgUr9wzyzDpnRJ94hcBJpQ8J9H/c=";
+    hash = "sha256-Mt99QTrWv+uuThL7tyM2wyOFj6/MrSKXg5ai0RNyyDE=";
   };
 
-  npmDepsHash = "sha256-XUDWvoJTpOQZCUyYbijD/hA1HVseHO19vAheJrPd1Gk=";
+  npmDepsHash = "sha256-6Dgf6wx0G0Ev8IPrgHU/dTdRNvrtKa+Shdvv1IJolN4=";
 
   dontNpmBuild = true;
 
