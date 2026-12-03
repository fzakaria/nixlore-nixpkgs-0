From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jalali-core: 1.0.0 -> 1.0.1
Date: Thu, 03 Dec 2026 10:43:26 +0000
Message-ID: <597021.patch.48d4c8eb8b05@nixpkgs.nixlore.dev>
In-Reply-To: <597021@nixpkgs.nixlore.dev>
References: <597021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597021/commits/48d4c8eb8b057390456d6cf3e6517d630b353e21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jalali-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jalali-core/default.nix b/pkgs/development/python-modules/jalali-core/default.nix
index f2b95dc93843..5c2afe781839 100644
--- a/pkgs/development/python-modules/jalali-core/default.nix
+++ b/pkgs/development/python-modules/jalali-core/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "jalali-core";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jalali_core";
     inherit version;
-    hash = "sha256-9Ch8cMYwMj3PCjqybfkFuk1FHiMKwfZbO7L3d5eJSis=";
+    hash = "sha256-mA6NlIXhiPXUOWxYbotvgekmr2/u8jJa9C8+BynEa+M=";
   };
 
   build-system = [ setuptools ];
