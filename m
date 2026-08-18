From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: 1.24.1 -> 1.25.0
Date: Tue, 18 Aug 2026 12:50:49 +0000
Message-ID: <553911.patch.e3d618e522cc@nixpkgs.nixlore.dev>
In-Reply-To: <553911@nixpkgs.nixlore.dev>
References: <553911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553911/commits/e3d618e522cc641b2807fc0f19d4a76b7b927594
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbrr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
index 29c25e36fbad..dfef585d372f 100644
--- a/pkgs/by-name/mk/mkbrr/package.nix
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mkbrr";
-  version = "1.24.1";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "mkbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O2zN/qdsIQqT+NieOW/XEKlVqPpacQwCbEQK1EYgSfE=";
+    hash = "sha256-sq6J3c3ksVzg3RtEq2LxJLi1CDv8VaKYLiOYxztMV7w=";
   };
 
-  vendorHash = "sha256-Ow8dQKBmFZj8QsAVqjLrYndklOrwcKOfhtZBdhyjXQs=";
+  vendorHash = "sha256-gZKPYItq6bmjdLBCuWdsdISlXvROmgXzRrD1qG4aQZk=";
 
   # From v1.23.0, a separate Go module (GUI) was introduced into the repo. Build only the cli tool.
   subPackages = [ "." ];
