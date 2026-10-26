From: "mirquee" <mirquee@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinchflat-ngx: 2026.10.15 -> 2026.10.20
Date: Mon, 26 Oct 2026 19:43:47 +0000
Message-ID: <579365.patch.1320710c43ff@nixpkgs.nixlore.dev>
In-Reply-To: <579365@nixpkgs.nixlore.dev>
References: <579365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579365/commits/1320710c43fff9926cafc6ed551f1f84ef23cbf2
X-GitHub-Login: mirquee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index 5a41f77f9fa8..c996175f3a51 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -15,13 +15,13 @@
 }:
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
-  version = "2026.10.16";
+  version = "2026.10.20";
 
   src = fetchFromGitHub {
     owner = "TheBadFella";
     repo = "Pinchflat-NGX";
     tag = version;
-    hash = "sha256-pbe3nKGDp8Hgt4clHzkRgqs4jXuRCGuK4oPSax0Sdqw=";
+    hash = "sha256-B48H/7WdURt/YIo4C4NvrHp+TtFuheJ523S5kJlZA9o=";
   };
 
   # force compile exqlite using our version
@@ -34,7 +34,7 @@ beamPackages.mixRelease rec {
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-${pname}";
     inherit src version;
-    hash = "sha256-LHUCZkC9ELiVKJvyhwmnEKcmMOmnfG81k5v+q36rN1Q=";
+    hash = "sha256-d6QNGBakyoeOrMZFIUkedacOY4porClARdM5swVX2fc=";
   };
   removeCookie = false;
 
