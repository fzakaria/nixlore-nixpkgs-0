From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynacat: 3.0.1 -> 3.0.2
Date: Fri, 30 Oct 2026 05:51:02 +0000
Message-ID: <580812.patch.be72ee9e48e5@nixpkgs.nixlore.dev>
In-Reply-To: <580812@nixpkgs.nixlore.dev>
References: <580812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580812/commits/be72ee9e48e5d68d7e4a42dfa90cfce678c70cc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynacat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
index cbeda0603921..64574279b889 100644
--- a/pkgs/by-name/dy/dynacat/package.nix
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dynacat";
-  version = "3.0.1";
+  version = "3.0.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "Panonim";
     repo = "dynacat";
     tag = finalAttrs.version;
-    hash = "sha256-RGR5C94PDv6XJek8zs1uQdhZNANnDN+csYGEZIDHhYU=";
+    hash = "sha256-Pqo/2MYFzqoGA8SrK6vzv3ndxnnHHXiyXkYyIPRhiGk=";
   };
 
-  vendorHash = "sha256-mpEeOPYhqJABNxheSHYWngyYJQJJTqtiW7dlm+O4LpI=";
+  vendorHash = "sha256-RyCKxVKyt0Srcpc9fKu0lXuq9HgO4/dqSNDciRhOa2U=";
 
   ldflags = [
     "-s"
