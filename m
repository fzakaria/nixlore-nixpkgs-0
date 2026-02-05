From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] pkgsite: 0.7.0-unstable-2026-11-24 -> 0.7.0-unstable-2026-12-09
Date: Thu, 05 Feb 2026 16:53:01 +0000
Message-ID: <487343.patch.c55ff313225e@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/c55ff313225ea52764ba8d10e106d56d5967e13d
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgsite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index 210b52d144fa..a2c4eeec95c6 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0.7.0-unstable-2026-11-24";
+  version = "0.7.0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "5cdc9874e632134a9e6731363058ee74398fc0ba";
-    hash = "sha256-Y8XSu8HFI2C2WBIO/ooAXF/J/cCl4I3v4M85PegTnjs=";
+    rev = "17388929f9be566ff7de27f4781bf9b95472f4a5";
+    hash = "sha256-5cRCDXVNG7meQ645GvFpGw1cKNNpeea7d6SFpdakTuI=";
   };
 
   vendorHash = "sha256-5zVjM8FENCWNa+zxjIPzY6uV8+j5L3jsqoFtfouRVkA=";
