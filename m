From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] depthcharge-tools: 0.6.4 -> 0.7.0
Date: Mon, 31 Aug 2026 23:29:07 +0000
Message-ID: <558619.patch.267d92c6564c@nixpkgs.nixlore.dev>
In-Reply-To: <558619@nixpkgs.nixlore.dev>
References: <558619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558619/commits/267d92c6564c1a38c8817bb3ffc96dd1ced071ab
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthcharge-tools/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/depthcharge-tools/package.nix b/pkgs/by-name/de/depthcharge-tools/package.nix
index 48c7b1e3c9c2..9638e90c7949 100644
--- a/pkgs/by-name/de/depthcharge-tools/package.nix
+++ b/pkgs/by-name/de/depthcharge-tools/package.nix
@@ -6,7 +6,6 @@
   lib,
   lz4,
   lzop,
-  makeWrapper,
   nix-update-script,
   python3Packages,
   ubootTools,
@@ -16,13 +15,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "depthcharge-tools";
-  version = "0.6.4";
+  version = "0.7.0";
   src = fetchFromGitLab {
     domain = "gitlab.postmarketos.org";
     owner = "postmarketOS";
     repo = "depthcharge-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-McnBtc0UpatKO4XBnMOHf2L8xxcrsRM/5DCbmAmfA1o=";
+    hash = "sha256-SaTJjbIoSxNCOY2/177qexLYLVMdEkqLrD3aWvsmTaM=";
   };
 
   pyproject = true;
