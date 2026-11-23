From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xacrodoc: 2.0.1 -> 2.0.2
Date: Mon, 23 Nov 2026 03:56:35 +0000
Message-ID: <591958.patch.f1cdded796e0@nixpkgs.nixlore.dev>
In-Reply-To: <591958@nixpkgs.nixlore.dev>
References: <591958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591958/commits/f1cdded796e02f0ed392a2bdc1e5bd8b333aacc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xacrodoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xacrodoc/package.nix b/pkgs/by-name/xa/xacrodoc/package.nix
index 609674515ed3..bd2be34f499d 100644
--- a/pkgs/by-name/xa/xacrodoc/package.nix
+++ b/pkgs/by-name/xa/xacrodoc/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xacrodoc";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamheins";
     repo = "xacrodoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zuyd+lVcrz06yEgapoTjOZP+mxfOsk52rQE33aKV0qI=";
+    hash = "sha256-sUJ391jTgPeKDrSMe6bm9oXKTHxv1JwMDjln5IDDEmM=";
   };
 
   build-system = [
