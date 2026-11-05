From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aperture: 0.5.0 -> 0.6.4
Date: Thu, 05 Nov 2026 04:32:24 +0000
Message-ID: <583462.patch.9ad03cb24a08@nixpkgs.nixlore.dev>
In-Reply-To: <583462@nixpkgs.nixlore.dev>
References: <583462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583462/commits/9ad03cb24a08b04fc29fec7223b9b8c49985282e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aperture/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aperture/package.nix b/pkgs/by-name/ap/aperture/package.nix
index 123319c2bab3..1ca3e0de08a3 100644
--- a/pkgs/by-name/ap/aperture/package.nix
+++ b/pkgs/by-name/ap/aperture/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "aperture";
-  version = "0.5.0";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "aperture";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XVLpIuBCavCbHcSMPFmxNxtdkr+jYy/AYjffzyKSYOg=";
+    hash = "sha256-x9mGOe40jPBnKWaU+T9adfDP4CIoEkQGn++5gIWtK4Y=";
   };
 
-  vendorHash = "sha256-I7StCuL8UifVXBvchG0VRWA5nZc+nwIpK6+PQfkVGGo=";
+  vendorHash = "sha256-7popjCZqTsWk3VnKv6DFW+Ri7ty3+8MGlI2VuH+eTjw=";
 
   subPackages = [ "cmd/aperture" ];
 
