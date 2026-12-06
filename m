From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miniflux: 1.1.6 -> 1.2.0
Date: Sun, 06 Dec 2026 18:25:51 +0000
Message-ID: <598407.patch.9b17c0aed95f@nixpkgs.nixlore.dev>
In-Reply-To: <598407@nixpkgs.nixlore.dev>
References: <598407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598407/commits/9b17c0aed95fc352e0f639a526a661efc2e391a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
index 6905b316d286..e07301cc3af7 100644
--- a/pkgs/development/python-modules/miniflux/default.nix
+++ b/pkgs/development/python-modules/miniflux/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "miniflux";
-  version = "1.1.6";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "python-client";
     tag = version;
-    hash = "sha256-xzQozsf6FURdf5HI6U8/26jbFmVYWDqXFt77iZ7pqP8=";
+    hash = "sha256-XoC/myyIV7t9QZJancPj7+D9r6Bj+ar5vzPqQgL4iYM=";
   };
   build-system = [ setuptools ];
 
