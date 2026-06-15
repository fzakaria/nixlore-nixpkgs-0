From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dae: 1.0.0 -> 1.1.0
Date: Mon, 15 Jun 2026 13:03:37 +0000
Message-ID: <531955.patch.247e161da438@nixpkgs.nixlore.dev>
In-Reply-To: <531955@nixpkgs.nixlore.dev>
References: <531955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531955/commits/247e161da4380bb126b020e9bd61c88e210ab7fa
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dae/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dae/package.nix b/pkgs/by-name/da/dae/package.nix
index 9c40cd6b4d9e..6ac073aeb8fb 100644
--- a/pkgs/by-name/da/dae/package.nix
+++ b/pkgs/by-name/da/dae/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "dae";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "daeuniverse";
     repo = "dae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RpbWZEoGrCq3Py0hu6YDie6ErDTLS3oabqScPzhCtm0=";
+    hash = "sha256-Kc51VQuqObxKXVXGv5CnDm4/3XYqjPvrpAQSVb2vxSM=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-u2DCHmX7vRNWIQ2Ir3UrxPGduggEqoUr1rnkDfwsT0I=";
+  vendorHash = "sha256-juxIsZt1T33epN8CbzDc02MmlW5PtYa4pcGxuX9OpH4=";
 
   proxyVendor = true;
 
