From: "Kittywhiskers Van Gogh" <hi@kw.vg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidden-bar: 1.10 -> 1.13.0
Date: Tue, 17 Nov 2026 10:15:57 +0000
Message-ID: <589442.patch.15af23ff4f1d@nixpkgs.nixlore.dev>
In-Reply-To: <589442@nixpkgs.nixlore.dev>
References: <589442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589442/commits/15af23ff4f1d89e12fd7f8163a9bda9b3dc1c9b7
X-GitHub-Login: kwvg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidden-bar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hidden-bar/package.nix b/pkgs/by-name/hi/hidden-bar/package.nix
index cc342ba837f2..fd3f4addfd7a 100644
--- a/pkgs/by-name/hi/hidden-bar/package.nix
+++ b/pkgs/by-name/hi/hidden-bar/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "hidden-bar";
-  version = "1.10";
+  version = "1.13.0";
 
   src = fetchurl {
     url = "https://github.com/dwarvesf/hidden/releases/download/v${version}/Hidden-Bar-v${version}-macos.zip";
-    hash = "sha256-qKX1KZ/fq1K9/7L1cop21MumkHVOmzsS8nvTjy52wLw=";
+    hash = "sha256-qBFxfYT6ukeOpmyqIk8zYKnl2ESnpQ+gkAnzLXgTGkQ=";
   };
 
   sourceRoot = ".";
