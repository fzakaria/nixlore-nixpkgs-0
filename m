From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harbor-cli: 0.0.27 -> 0.0.28
Date: Thu, 26 Nov 2026 19:29:21 +0000
Message-ID: <593780.patch.0fa985275b7f@nixpkgs.nixlore.dev>
In-Reply-To: <593780@nixpkgs.nixlore.dev>
References: <593780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593780/commits/0fa985275b7f0bccfe0767935507d76eccee7016
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harbor-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harbor-cli/package.nix b/pkgs/by-name/ha/harbor-cli/package.nix
index de1f33b25366..f2bd3915e4ab 100644
--- a/pkgs/by-name/ha/harbor-cli/package.nix
+++ b/pkgs/by-name/ha/harbor-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "harbor-cli";
-  version = "0.0.27";
+  version = "0.0.28";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "goharbor";
     repo = "harbor-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GlyEYdy6yQJzQVHIyvpmbbWOqPHYkOk5Hn9s1v/Uz14=";
+    hash = "sha256-Ug7j4q7CCGFFV68nPCv70TkZ5P3w2BcKtyiuOS/ze6Y=";
   };
 
-  vendorHash = "sha256-mvXsMm37Qd1Z77C6ca2UsyFN6PELE3XYf8uFW/HdoFc=";
+  vendorHash = "sha256-8ANLTDYDfAAOf0c5hqVpxgVJ47PUZvIXFFdZH1XCghU=";
 
   excludedPackages = [
     "dagger"
