From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.treq: 25.5.0 -> 26.7.0
Date: Thu, 02 Jul 2026 05:43:22 +0000
Message-ID: <537682.patch.bc934f323ddd@nixpkgs.nixlore.dev>
In-Reply-To: <537682@nixpkgs.nixlore.dev>
References: <537682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537682/commits/bc934f323ddd559538e384a23b580c7f5ae5c4bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
index 29c65ae713d8..a26c6eabdfe2 100644
--- a/pkgs/development/python-modules/treq/default.nix
+++ b/pkgs/development/python-modules/treq/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "treq";
-  version = "25.5.0";
+  version = "26.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Jd3jpVroXsLyxWMyyZrvJVqxT5l9DQBVLr/xNTipgEo=";
+    hash = "sha256-Q+co4SrKLYl8Ymzwfce0OSdJtz3gUKfWbghss6bhXak=";
   };
 
   nativeBuildInputs = [
