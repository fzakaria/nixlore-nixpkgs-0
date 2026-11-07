From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pkgs: 0.21.0 -> 0.22.0
Date: Sat, 07 Nov 2026 15:24:04 +0000
Message-ID: <584535.patch.d58019bab461@nixpkgs.nixlore.dev>
In-Reply-To: <584535@nixpkgs.nixlore.dev>
References: <584535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584535/commits/d58019bab4616f31d66ef7e796cb44d6dab54da5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pkgs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
index 1f4a65fe1a21..c99fbbb2a148 100644
--- a/pkgs/by-name/gi/git-pkgs/package.nix
+++ b/pkgs/by-name/gi/git-pkgs/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule rec {
   pname = "git-pkgs";
-  version = "0.21.0";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule rec {
     owner = "git-pkgs";
     repo = "git-pkgs";
     tag = "v${version}";
-    hash = "sha256-riT+LhjO3VU9dAHpqoC94l/nP2FMlMrgOJyUflhSoNk=";
+    hash = "sha256-SmHJzPYqIZzVrLp5HpwbtZ0lVPobY5q8xsUyojhzvVo=";
   };
 
-  vendorHash = "sha256-puxgPidpdjRlqTKa13VY6wUxbQcwkMSw69cFOM0HUqM=";
+  vendorHash = "sha256-9yfNU+RB+EoHyLwgf1MPYIPXb2hhQlQCd0bXm0ZDF9I=";
 
   subPackages = [ "." ];
 
