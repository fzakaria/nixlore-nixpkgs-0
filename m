From: "Andrew Sukach" <andrew@sukach.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rectangle-pro: 3.63 -> 3.68
Date: Sun, 15 Feb 2026 19:49:14 +0000
Message-ID: <490810.patch.461c22c6d536@nixpkgs.nixlore.dev>
In-Reply-To: <490810@nixpkgs.nixlore.dev>
References: <490810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490810/commits/461c22c6d53636b03325695b6380eabb28d3ae2a
X-GitHub-Login: sookach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rectangle-pro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rectangle-pro/package.nix b/pkgs/by-name/re/rectangle-pro/package.nix
index e82940b53a39..e2f832212398 100644
--- a/pkgs/by-name/re/rectangle-pro/package.nix
+++ b/pkgs/by-name/re/rectangle-pro/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rectangle-pro";
-  version = "3.63";
+  version = "3.68";
 
   src = fetchurl {
     url = "https://rectangleapp.com/pro/downloads/Rectangle%20Pro%20${finalAttrs.version}.dmg";
-    hash = "sha256-ysRIf19Woo6odCEgkNfoRDelF7gflDhaiNH+hjygz/Q=";
+    hash = "sha256-8tS9vH55A4h7q+eMDGKolcK6o8HbgAXcPmLlzbI3W8E=";
   };
 
   sourceRoot = ".";
