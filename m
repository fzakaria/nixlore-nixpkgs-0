From: "permahorse" <13556996+permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: update changed maintainer username
Date: Fri, 28 Nov 2025 22:00:37 +0000
Message-ID: <466074.patch.91d40ad8dae3@nixpkgs.nixlore.dev>
In-Reply-To: <466074@nixpkgs.nixlore.dev>
References: <466074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466074/commits/91d40ad8dae3e60258ffed6270bc3ee1824361d2
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 10 +++++-----
 pkgs/by-name/ho/houdini/package.nix |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f0a06a71c1e7..d56748ffdc0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20393,11 +20393,6 @@
     github = "peat-psuwit";
     githubId = 6771175;
   };
-  pedohorse = {
-    github = "permahorse";
-    githubId = 13556996;
-    name = "pedohorse";
-  };
   pedrohlc = {
     email = "root@pedrohlc.com";
     github = "PedroHLC";
@@ -20447,6 +20442,11 @@
     github = "peret";
     githubId = 617977;
   };
+  permahorse = {
+    github = "permahorse";
+    githubId = 13556996;
+    name = "permahorse";
+  };
   perstark = {
     email = "perstark.se@gmail.com";
     github = "perstarkse";
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 7d74e20b19d3..131f56cf4026 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -126,7 +126,7 @@ buildFHSEnv {
     maintainers = with lib.maintainers; [
       canndrew
       kwohlfahrt
-      pedohorse
+      permahorse
     ];
   };
 }
