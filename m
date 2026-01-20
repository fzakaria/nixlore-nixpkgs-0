From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmcfp: 1.4.2 -> 2.0.0
Date: Tue, 20 Jan 2026 14:02:19 +0000
Message-ID: <481955.patch.d181752b3172@nixpkgs.nixlore.dev>
In-Reply-To: <481955@nixpkgs.nixlore.dev>
References: <481955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481955/commits/d181752b3172f66b464d85b9fb2281617a3187b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmcfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmcfp/package.nix b/pkgs/by-name/li/libmcfp/package.nix
index 1f7f8295b2ed..8cfdf4ea97cf 100644
--- a/pkgs/by-name/li/libmcfp/package.nix
+++ b/pkgs/by-name/li/libmcfp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmcfp";
-  version = "1.4.2";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "mhekkel";
     repo = "libmcfp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qKmSkVuxY5kXQ1eSs/T500lFpCLzU3sXAoUmpXhTUp4=";
+    hash = "sha256-g/gg4xRFmPrZ1baFRm1Yyw1YaBKJmHV7/AXekb9amgM=";
   };
 
   nativeBuildInputs = [
