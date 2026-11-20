From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tusd: 2.10.1 -> 2.10.2
Date: Fri, 20 Nov 2026 06:24:39 +0000
Message-ID: <590750.patch.3319f63bc3fc@nixpkgs.nixlore.dev>
In-Reply-To: <590750@nixpkgs.nixlore.dev>
References: <590750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590750/commits/3319f63bc3fc85c453736aba5c8a10e3e38d0e28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tusd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index 1c0489037437..127574a97a2d 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tusd";
-  version = "2.10.1";
+  version = "2.10.2";
 
   src = fetchFromGitHub {
     owner = "tus";
     repo = "tusd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uUug+Es1ioGjwPmwU9NuuIVnxbn5M/oorSsvjKTNFXU=";
+    hash = "sha256-fE8r9KqHNgP51F+RMUO0k5P5jSXnd3eVRYGPLa+IvJM=";
   };
 
-  vendorHash = "sha256-IxzQFZtT3Krg+lNGomvMciooM1m4k8npExD80bIpAFQ=";
+  vendorHash = "sha256-xH1y6IaEz2Np0d27Yu92h9Y/IsUroVwLky/wWf0QKvY=";
 
   ldflags = [
     "-X github.com/tus/tusd/v2/cmd/tusd/cli.VersionName=v${finalAttrs.version}"
