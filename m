From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinchflat-ngx: 2026.10.15 -> 2026.10.16
Date: Fri, 16 Oct 2026 22:32:33 +0000
Message-ID: <575016.patch.8af29a546527@nixpkgs.nixlore.dev>
In-Reply-To: <575016@nixpkgs.nixlore.dev>
References: <575016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575016/commits/8af29a546527541f0feb1b7821f0c66f121f2542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index e4860889e0cc..5a41f77f9fa8 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -15,13 +15,13 @@
 }:
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
-  version = "2026.10.15";
+  version = "2026.10.16";
 
   src = fetchFromGitHub {
     owner = "TheBadFella";
     repo = "Pinchflat-NGX";
     tag = version;
-    hash = "sha256-a6Clfi1jib7nCGRjhDXSPIQFF6n7NAOJtQxsr2WHszQ=";
+    hash = "sha256-pbe3nKGDp8Hgt4clHzkRgqs4jXuRCGuK4oPSax0Sdqw=";
   };
 
   # force compile exqlite using our version
