From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinchflat-ngx: 2026.10.20 -> 2026.11.2
Date: Tue, 10 Nov 2026 03:45:45 +0000
Message-ID: <585898.patch.8e74d579cc1e@nixpkgs.nixlore.dev>
In-Reply-To: <585898@nixpkgs.nixlore.dev>
References: <585898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585898/commits/8e74d579cc1e3e12cf366b74fc86a3181fce95ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index c996175f3a51..7cd140671fba 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -15,13 +15,13 @@
 }:
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
-  version = "2026.10.20";
+  version = "2026.11.2";
 
   src = fetchFromGitHub {
     owner = "TheBadFella";
     repo = "Pinchflat-NGX";
     tag = version;
-    hash = "sha256-B48H/7WdURt/YIo4C4NvrHp+TtFuheJ523S5kJlZA9o=";
+    hash = "sha256-mEEaDkrlZCd26lsqjh5xILxVsjtZySpjjf8Sy1OVMu0=";
   };
 
   # force compile exqlite using our version
@@ -34,13 +34,13 @@ beamPackages.mixRelease rec {
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-${pname}";
     inherit src version;
-    hash = "sha256-d6QNGBakyoeOrMZFIUkedacOY4porClARdM5swVX2fc=";
+    hash = "sha256-K+iC2H1O4MI9dJenq9/8jFX6LO/nLV28fbsZ35DjaDw=";
   };
   removeCookie = false;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/assets/yarn.lock";
-    hash = "sha256-m842N1+CcCw8mgyH+zZdIcyAr4tcCrKFwTJwmfHHOyw=";
+    hash = "sha256-pPXESvQCAuvNfCu/9xC90+IUxx2CGlSGPzw7kdQx/Vo=";
   };
 
   nativeBuildInputs = [
