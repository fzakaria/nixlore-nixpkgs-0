From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nameparser: 2.1.0 -> 2.3.0
Date: Thu, 10 Sep 2026 11:15:57 +0000
Message-ID: <561888.patch.0470ef0875d3@nixpkgs.nixlore.dev>
In-Reply-To: <561888@nixpkgs.nixlore.dev>
References: <561888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561888/commits/0470ef0875d313d7c59c7c79c9b42e6032c9c802
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nameparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nameparser/default.nix b/pkgs/development/python-modules/nameparser/default.nix
index 51a2795bae8d..c8ad76acdc92 100644
--- a/pkgs/development/python-modules/nameparser/default.nix
+++ b/pkgs/development/python-modules/nameparser/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nameparser";
-  version = "2.1.0";
+  version = "2.3.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "derek73";
     repo = "python-nameparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MDzw2F9oH6cvvIYxYRv85+e61uGYFDWubfJ+WP8h7mQ=";
+    hash = "sha256-rNd+kVfV6poPXjctYwtBm8nf7QWnUI5LAfEcJLUdBlM=";
   };
 
   build-system = [ setuptools ];
