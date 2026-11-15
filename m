From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corrscope: 0.11.0 -> 0.11.1
Date: Sun, 15 Nov 2026 17:22:16 +0000
Message-ID: <588674.patch.e7d09d8c1125@nixpkgs.nixlore.dev>
In-Reply-To: <588674@nixpkgs.nixlore.dev>
References: <588674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588674/commits/e7d09d8c1125bfd4267ca819993df23bc1f5449a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corrscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corrscope/package.nix b/pkgs/by-name/co/corrscope/package.nix
index 70cfdedd6482..f23fa827d7a4 100644
--- a/pkgs/by-name/co/corrscope/package.nix
+++ b/pkgs/by-name/co/corrscope/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "corrscope";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "corrscope";
     repo = "corrscope";
     tag = finalAttrs.version;
-    hash = "sha256-76qa4jOSncK1eDly/uXJzpWWdsEz7Hg3DyFb7rmrQBc=";
+    hash = "sha256-oA3ysMS0MYaz9lC4P9I56SvKgY/+n1WAuN0mj3JIdNg=";
   };
 
   nativeBuildInputs = with qt6Packages; [
