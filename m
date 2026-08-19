From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xash3d-fwgs: 0-unstable-2026-04-03 -> continuous-back-to-the-c99
Date: Wed, 19 Aug 2026 11:46:19 +0000
Message-ID: <554261.patch.d0c6e3e28ef4@nixpkgs.nixlore.dev>
In-Reply-To: <554261@nixpkgs.nixlore.dev>
References: <554261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554261/commits/d0c6e3e28ef473c4c0ba189644970a918ab73198
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xash3d-fwgs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
index ec155f7d9c7d..48521a49d3c5 100644
--- a/pkgs/by-name/xa/xash3d-fwgs/package.nix
+++ b/pkgs/by-name/xa/xash3d-fwgs/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "xash3d-fwgs";
-  version = "0-unstable-2026-04-03";
+  version = "continuous-back-to-the-c99";
 
   src = fetchFromGitHub {
     owner = "FWGS";
