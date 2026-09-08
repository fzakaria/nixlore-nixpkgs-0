From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv-sort: 0.7.1 -> 0.8.0
Date: Tue, 08 Sep 2026 17:57:25 +0000
Message-ID: <561346.patch.aa62d0eb4a39@nixpkgs.nixlore.dev>
In-Reply-To: <561346@nixpkgs.nixlore.dev>
References: <561346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561346/commits/aa62d0eb4a39e0ef44b1d3f94cf430cec64b9b12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv-sort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
index 697b29d4f305..6af9c9d8d910 100644
--- a/pkgs/by-name/uv/uv-sort/package.nix
+++ b/pkgs/by-name/uv/uv-sort/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "uv-sort";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   # Build from GitHub does not work. Use fetchPypi instead of fetchFromGitHub.
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     pname = "uv_sort";
     inherit (finalAttrs) version;
-    hash = "sha256-CFry9+w28S8MhWgSqRG8FTQTQ3eYnxO5xSgQIi/xmkc=";
+    hash = "sha256-GXR9aN2s0ryFl2KMED9ggUPt3ddXfOrzsdUNkyhsT6E=";
   };
 
   build-system = with python3Packages; [
