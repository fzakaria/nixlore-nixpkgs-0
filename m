From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depthcharge-tools: 0.7.0 -> 0.7.1
Date: Thu, 08 Oct 2026 22:52:52 +0000
Message-ID: <571908.patch.ada0c9921739@nixpkgs.nixlore.dev>
In-Reply-To: <571908@nixpkgs.nixlore.dev>
References: <571908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571908/commits/ada0c9921739eb8a42f4c44b32667f051fd534eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthcharge-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
index 9638e90c7949..48dc6bbd6958 100644
--- a/pkgs/by-name/de/depthcharge-tools/package.nix
+++ b/pkgs/by-name/de/depthcharge-tools/package.nix
@@ -15,13 +15,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "depthcharge-tools";
-  version = "0.7.0";
+  version = "0.7.1";
   src = fetchFromGitLab {
     domain = "gitlab.postmarketos.org";
     owner = "postmarketOS";
     repo = "depthcharge-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SaTJjbIoSxNCOY2/177qexLYLVMdEkqLrD3aWvsmTaM=";
+    hash = "sha256-kwtl/hUZ57quVQRSHLWHCzSuUmhH/uOfoGkcvqvF8rQ=";
   };
 
   pyproject = true;
