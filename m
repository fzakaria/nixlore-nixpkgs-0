From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxr-loader: 1.1.62 -> 1.1.65
Date: Fri, 11 Sep 2026 09:38:23 +0000
Message-ID: <562222.patch.56e5a838cc25@nixpkgs.nixlore.dev>
In-Reply-To: <562222@nixpkgs.nixlore.dev>
References: <562222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562222/commits/56e5a838cc25cef83cb8a20c560a4f5d00638e6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxr-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index 565d15b30a37..bfb3811d19c1 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openxr-loader";
-  version = "1.1.62";
+  version = "1.1.65";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenXR-SDK-Source";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-FEjn42uK27HI50CKxoD08T0LJdH4d3Fc1HLwdnsYRDU=";
+    hash = "sha256-NFsbjGgraHnvOHkoDbjRJn0bssT4kjUY0srjEvvdapY=";
   };
 
   nativeBuildInputs = [
