From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.23.0 -> 0.23.2
Date: Sat, 21 Nov 2026 06:08:38 +0000
Message-ID: <591182.patch.e63b0bd360fa@nixpkgs.nixlore.dev>
In-Reply-To: <591182@nixpkgs.nixlore.dev>
References: <591182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591182/commits/e63b0bd360fa64317fbb9baacbc3d7b855b1ca97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 28b31884fb67..62bbc4eb3712 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.23.0";
+  version = "0.23.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-i3MBrb5s37MhTEXChCX4Gro52BJe0TfdE/balQQwG38=";
+    hash = "sha256-ScOrlAkTa2yib4NDZd0vhnXdnBIZbvXKv3KY7T6WdOU=";
   };
 
   build-system = [ setuptools ];
