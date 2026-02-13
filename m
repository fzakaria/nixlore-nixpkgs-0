From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxr-loader: 1.1.54 -> 1.1.62
Date: Fri, 13 Feb 2026 22:26:06 +0000
Message-ID: <490241.patch.1210ca5c4acb@nixpkgs.nixlore.dev>
In-Reply-To: <490241@nixpkgs.nixlore.dev>
References: <490241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490241/commits/1210ca5c4acbb210d5890c8a1dcdca9643b99f18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxr-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index 12cb9367e534..565d15b30a37 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openxr-loader";
-  version = "1.1.54";
+  version = "1.1.62";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenXR-SDK-Source";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-7aip1ymZqQ7XQottD9jVb7SBPAlGaj6e27tH6aXYc2I=";
+    hash = "sha256-FEjn42uK27HI50CKxoD08T0LJdH4d3Fc1HLwdnsYRDU=";
   };
 
   nativeBuildInputs = [
