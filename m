From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eksctl: 0.232.0 -> 0.233.0
Date: Fri, 04 Dec 2026 02:29:26 +0000
Message-ID: <597299.patch.dbb4e52f9cf8@nixpkgs.nixlore.dev>
In-Reply-To: <597299@nixpkgs.nixlore.dev>
References: <597299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597299/commits/dbb4e52f9cf89d98bbd0389cfc40be8ffc3bc27f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/eksctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ek/eksctl/package.nix b/pkgs/by-name/ek/eksctl/package.nix
index 3eacc106e0ad..b5a223b52299 100644
--- a/pkgs/by-name/ek/eksctl/package.nix
+++ b/pkgs/by-name/ek/eksctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "eksctl";
-  version = "0.232.0";
+  version = "0.233.0";
 
   src = fetchFromGitHub {
     owner = "eksctl-io";
     repo = "eksctl";
     rev = finalAttrs.version;
-    hash = "sha256-6cAAP61MO9qNJElzUUU8lRtp7cq/ztQzmvC2XOpzOGk=";
+    hash = "sha256-4GiXzVMVWWNkPp9/SM2wXkQcErQaRjxtyUnLxfPYcX0=";
   };
 
-  vendorHash = "sha256-AMqsuxGx35sX0DthNkcISRVJued0MdxltVhltr1EUVY=";
+  vendorHash = "sha256-XwrJI2JX5Ycot+IJC7Vb3+XFH8zygYHmV0rzvF9f+0U=";
 
   doCheck = false;
 
