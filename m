From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: 1.25.0 -> 1.27.0
Date: Sat, 14 Nov 2026 18:36:01 +0000
Message-ID: <588298.patch.c8dc8e698c51@nixpkgs.nixlore.dev>
In-Reply-To: <588298@nixpkgs.nixlore.dev>
References: <588298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588298/commits/c8dc8e698c516b5345b6f17aff9c4f557aba428e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbrr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
index dfef585d372f..b1dad64916be 100644
--- a/pkgs/by-name/mk/mkbrr/package.nix
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mkbrr";
-  version = "1.25.0";
+  version = "1.27.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "mkbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sq6J3c3ksVzg3RtEq2LxJLi1CDv8VaKYLiOYxztMV7w=";
+    hash = "sha256-dK33AjsurzL80sqpvcZQd0cWZXRn2A3UjESp2DeI0lI=";
   };
 
-  vendorHash = "sha256-gZKPYItq6bmjdLBCuWdsdISlXvROmgXzRrD1qG4aQZk=";
+  vendorHash = "sha256-dkj9Gpg8TDVNXRTHhvXSCkTJf6NkfHeKkqEQmyzcMLk=";
 
   # From v1.23.0, a separate Go module (GUI) was introduced into the repo. Build only the cli tool.
   subPackages = [ "." ];
