From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-sitemap: 2.7.2 -> 2.9.0
Date: Thu, 09 Oct 2025 21:25:17 +0000
Message-ID: <450450.patch.fbdf9cb94f87@nixpkgs.nixlore.dev>
In-Reply-To: <450450@nixpkgs.nixlore.dev>
References: <450450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450450/commits/fbdf9cb94f8744c9edbfa17f7d72173bccc4c33a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-sitemap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-sitemap/default.nix b/pkgs/development/python-modules/sphinx-sitemap/default.nix
index 62b05befbb5a..1d1315f6febb 100644
--- a/pkgs/development/python-modules/sphinx-sitemap/default.nix
+++ b/pkgs/development/python-modules/sphinx-sitemap/default.nix
@@ -11,7 +11,7 @@
 }:
 let
   pname = "sphinx-sitemap";
-  version = "2.7.2";
+  version = "2.9.0";
 in
 buildPythonPackage rec {
   inherit pname version;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jdillard";
     repo = "sphinx-sitemap";
     tag = "v${version}";
-    hash = "sha256-b8eo77Ab9w8JR6mLqXcIWeTkuJFTHjJBk440fksBbyw=";
+    hash = "sha256-TiR6F9wMWOGYexSKDzbSPPq0oiIDrZwSiO3a9DajL+0=";
   };
 
   build-system = [ setuptools ];
