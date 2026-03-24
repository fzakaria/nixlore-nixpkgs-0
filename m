From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miniflux: 1.1.5 -> 1.1.6
Date: Tue, 24 Mar 2026 10:40:43 +0000
Message-ID: <502996.patch.eb56abfdb250@nixpkgs.nixlore.dev>
In-Reply-To: <502996@nixpkgs.nixlore.dev>
References: <502996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502996/commits/eb56abfdb25043286865a600c11c4c3b2351ed50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
index b04c503ecf50..6905b316d286 100644
--- a/pkgs/development/python-modules/miniflux/default.nix
+++ b/pkgs/development/python-modules/miniflux/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "miniflux";
-  version = "1.1.5";
+  version = "1.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miniflux";
     repo = "python-client";
     tag = version;
-    hash = "sha256-RnND/NBTpmqT1UubGQLM7NVpIYKvue7CnRXWG0scqPo=";
+    hash = "sha256-xzQozsf6FURdf5HI6U8/26jbFmVYWDqXFt77iZ7pqP8=";
   };
   build-system = [ setuptools ];
 
