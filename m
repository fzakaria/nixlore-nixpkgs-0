From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: 1.1.0 -> 1.2.0
Date: Sat, 19 Sep 2026 17:25:17 +0000
Message-ID: <564989.patch.66e10e2c3345@nixpkgs.nixlore.dev>
In-Reply-To: <564989@nixpkgs.nixlore.dev>
References: <564989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564989/commits/66e10e2c33454384b7b0a966273bb40590163d10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pychess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index ff564cb0b72b..bfd3705196df 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pychess";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pychess";
     repo = "pychess";
     rev = finalAttrs.version;
-    hash = "sha256-MSz5RiPpmlySjljhDlkvXtO6t3UO58zx+uGsV9R6F1A=";
+    hash = "sha256-JnuXk9xYPTzcDTjdFDU5G+YFIgvA9unP8LZNAkpQwfY=";
   };
 
   nativeBuildInputs = [
