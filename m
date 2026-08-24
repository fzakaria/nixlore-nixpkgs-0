From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-treebeard: 7.0.0 -> 7.0.3
Date: Mon, 24 Aug 2026 05:04:12 +0000
Message-ID: <555953.patch.09fbf7ecf5b1@nixpkgs.nixlore.dev>
In-Reply-To: <555953@nixpkgs.nixlore.dev>
References: <555953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555953/commits/09fbf7ecf5b164cd927570eef1e2493d58738f47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-treebeard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-treebeard/default.nix b/pkgs/development/python-modules/django-treebeard/default.nix
index 7c94273b7bcb..4497876edcc4 100644
--- a/pkgs/development/python-modules/django-treebeard/default.nix
+++ b/pkgs/development/python-modules/django-treebeard/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-treebeard";
-  version = "7.0.0";
+  version = "7.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-treebeard";
     repo = "django-treebeard";
     tag = finalAttrs.version;
-    hash = "sha256-GvW5QjCuour56NhAt2o2eQ6g2UoXZnukXGVWop1tjSk=";
+    hash = "sha256-7FdZ7U71srWa6JP2MWloH91OnrQ1y/z2ugfW+PyAJGc=";
   };
 
   build-system = [ setuptools ];
