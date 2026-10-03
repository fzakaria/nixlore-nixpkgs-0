From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-amf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 10:07:08 +0000
Message-ID: <569735.patch.81f5d5578d18@nixpkgs.nixlore.dev>
In-Reply-To: <569735@nixpkgs.nixlore.dev>
References: <569735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569735/commits/81f5d5578d188fdcdf2d3db6220c5b517a7e17ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-amf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-amf/package.nix b/pkgs/by-name/fr/free5gc-amf/package.nix
index c238e3d28f82..d0de3a6cfeb8 100644
--- a/pkgs/by-name/fr/free5gc-amf/package.nix
+++ b/pkgs/by-name/fr/free5gc-amf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-amf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "amf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u6YTolYFNOdTtugUacw+4AJhAcBBvsd8FgS8Go8bwLU=";
+    hash = "sha256-0JsudHybcv0AU/uqGfKkP4AWHGdehJDoXDEdFLoQB30=";
   };
 
-  vendorHash = "sha256-j2ND8E8SL6E5XGW/6H0cYkgSaRjvOl8klWazuqqlD4Y=";
+  vendorHash = "sha256-xug6R248+RLah4lfur3hv5kTpM9YIXVFeTlA+4NNZZE=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
