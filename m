From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raffi: 0.25.0 -> 0.26.0
Date: Tue, 27 Oct 2026 09:42:39 +0000
Message-ID: <579602.patch.e812bd3029e6@nixpkgs.nixlore.dev>
In-Reply-To: <579602@nixpkgs.nixlore.dev>
References: <579602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579602/commits/e812bd3029e609be263b5794764803b9066249cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
index 5455649b4033..d945510a5e2b 100644
--- a/pkgs/by-name/ra/raffi/package.nix
+++ b/pkgs/by-name/ra/raffi/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raffi";
-  version = "0.25.0";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "raffi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QqUDIf7mUdhyhEZRVdm7L0ktqi49KATHv/2fwotoelc=";
+    hash = "sha256-2p8seAYWO2DhUvGIAMFQsS9IgWusIsUNf1WlmcoN3/c=";
   };
 
-  cargoHash = "sha256-skCVhLmPY33vwZB+cYOJQfhq7JcF7o4X1qRq4G5HqOg=";
+  cargoHash = "sha256-4bojdlSDOz+wGrlx+dxYcBuMze+igt/TOFOGSU1ekLQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
