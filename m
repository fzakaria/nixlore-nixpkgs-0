From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powertop-macos: 1.3.3 -> 1.3.7
Date: Mon, 03 Aug 2026 13:02:09 +0000
Message-ID: <548810.patch.ab3406e03bc2@nixpkgs.nixlore.dev>
In-Reply-To: <548810@nixpkgs.nixlore.dev>
References: <548810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548810/commits/ab3406e03bc27215bbc443bc3b1a29ef3f136bb4
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kDolphin/PowerTop/releases/tag/v1.3.7
---
 pkgs/by-name/po/powertop-macos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powertop-macos/package.nix b/pkgs/by-name/po/powertop-macos/package.nix
index bc763dd2fc88..bbad222196af 100644
--- a/pkgs/by-name/po/powertop-macos/package.nix
+++ b/pkgs/by-name/po/powertop-macos/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "powertop-macos";
-  version = "1.3.3";
+  version = "1.3.7";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/kDolphin/PowerTop/releases/download/v${finalAttrs.version}/PowerTop.zip";
-    hash = "sha256-GIuhJVyKjFsltlg9zZByHryaIYV6F+5Uj1yTucOL9Gw=";
+    hash = "sha256-rwzwCIwyXI9RKSFC4OaNGJZS16zeaw1WpY8ntctDssQ=";
   };
 
   nativeBuildInputs = [
