From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.10.2 -> 2.11.0
Date: Mon, 17 Nov 2025 07:02:32 +0000
Message-ID: <462498.patch.2bbd614b3743@nixpkgs.nixlore.dev>
In-Reply-To: <462498@nixpkgs.nixlore.dev>
References: <462498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462498/commits/2bbd614b374304a3f21719c38d9a6f9f0432382f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wails/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/wails/package.nix b/pkgs/by-name/wa/wails/package.nix
index 1a0e02472408..1a8a14099d19 100644
--- a/pkgs/by-name/wa/wails/package.nix
+++ b/pkgs/by-name/wa/wails/package.nix
@@ -16,18 +16,18 @@
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.10.2";
+  version = "2.11.0";
 
-  src =
-    fetchFromGitHub {
-      owner = "wailsapp";
-      repo = "wails";
-      tag = "v${version}";
-      hash = "sha256-b0ns2cXlUT5tPbVEOzQGftxoUqGEDuzj+2KDxNnfs4c=";
-    }
-    + "/v2";
+  src = fetchFromGitHub {
+    owner = "wailsapp";
+    repo = "wails";
+    tag = "v${version}";
+    hash = "sha256-H1Nml2vhCx4IB/CT+kDro5joAw8ewpxoQjDgvqamAr8=";
+  };
+
+  sourceRoot = "${src.name}/v2";
 
-  vendorHash = "sha256-u1NoAHxBSzw44W3l5MzMxMUjgrfM9EDkKwR4GAPQBVE=";
+  vendorHash = "sha256-RgRrKok06HDg6j5tbOmtX9mOl/t6eXuCwQ2OhOXbHUU=";
 
   proxyVendor = true;
 
