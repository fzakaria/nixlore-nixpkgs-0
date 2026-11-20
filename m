From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raffi: 0.26.0 -> 0.28.0
Date: Fri, 20 Nov 2026 09:26:14 +0000
Message-ID: <590779.patch.7575fef95fd4@nixpkgs.nixlore.dev>
In-Reply-To: <590779@nixpkgs.nixlore.dev>
References: <590779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590779/commits/7575fef95fd437b7b7133bd0bf909ec89b116553
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
index da389b9045da..a258418dd280 100644
--- a/pkgs/by-name/ra/raffi/package.nix
+++ b/pkgs/by-name/ra/raffi/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raffi";
-  version = "0.26.0";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "raffi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2p8seAYWO2DhUvGIAMFQsS9IgWusIsUNf1WlmcoN3/c=";
+    hash = "sha256-mft3inmZMe+8utMA34uEKwcUVLhFA0SxH0djqoaKz8Y=";
   };
 
-  cargoHash = "sha256-4bojdlSDOz+wGrlx+dxYcBuMze+igt/TOFOGSU1ekLQ=";
+  cargoHash = "sha256-QPlClKiKrhDiLJlljWj8VeIdhOjYFx6HqbQqJTlOi8k=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
