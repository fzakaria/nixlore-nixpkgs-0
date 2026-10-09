From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-core: 0.3.0 -> 0.3.1
Date: Fri, 09 Oct 2026 22:45:50 +0000
Message-ID: <572278.patch.43f4152bd984@nixpkgs.nixlore.dev>
In-Reply-To: <572278@nixpkgs.nixlore.dev>
References: <572278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572278/commits/43f4152bd984409c54b59f02d65309f5e401e7ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stackit-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-core/default.nix b/pkgs/development/python-modules/stackit-core/default.nix
index 3ca777592b34..dd96421b46a1 100644
--- a/pkgs/development/python-modules/stackit-core/default.nix
+++ b/pkgs/development/python-modules/stackit-core/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-core";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_core";
     inherit (finalAttrs) version;
-    hash = "sha256-v9ItsZYLRz4DSk/xxDDHk5r/HKCVh8D0fgIKet1E01I=";
+    hash = "sha256-YWmYZbYK7Kh3hD6AcsrDgzuOP0acBDswZQfsyWYSQwE=";
   };
 
   build-system = [ hatchling ];
