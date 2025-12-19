From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luma-core: 2.5.2 -> 2.5.3
Date: Fri, 19 Dec 2025 21:30:53 +0000
Message-ID: <472516.patch.6626d14ed353@nixpkgs.nixlore.dev>
In-Reply-To: <472516@nixpkgs.nixlore.dev>
References: <472516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472516/commits/6626d14ed353e250875fd0700d0c5e44ee96419e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luma-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
index 3e51efd37cca..845f7d21f53d 100644
--- a/pkgs/development/python-modules/luma-core/default.nix
+++ b/pkgs/development/python-modules/luma-core/default.nix
@@ -12,12 +12,12 @@
 }:
 buildPythonPackage rec {
   pname = "luma-core";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchPypi {
     pname = "luma_core";
     inherit version;
-    hash = "sha256-Lkb4dW3OSdO1OT2re1IcO8ba1vXmpiCLVbygtxGt+zE=";
+    hash = "sha256-7PscEvwy+O5s/w9hOASyYJOHwXVH9znQAmSfLm1W7C8=";
   };
 
   build-system = [ setuptools ];
