From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directx-headers: update hash after tag moved
Date: Fri, 26 Sep 2025 18:29:14 +0000
Message-ID: <446424.patch.22c26a6f1515@nixpkgs.nixlore.dev>
In-Reply-To: <446424@nixpkgs.nixlore.dev>
References: <446424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446424/commits/22c26a6f15158cd852ef13bfa8a79a91ea5c2cca
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old tag: https://github.com/microsoft/DirectX-Headers/commit/e2db6d9b98160c7b10e41b87ccf3ab43e59cd899
New tag: https://github.com/microsoft/DirectX-Headers/commit/64c650b0c6642ab0f3cdf674e38401e02ccd2460
---
 pkgs/by-name/di/directx-headers/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/directx-headers/package.nix b/pkgs/by-name/di/directx-headers/package.nix
index e71eea2893d6..5889cfc534e7 100644
--- a/pkgs/by-name/di/directx-headers/package.nix
+++ b/pkgs/by-name/di/directx-headers/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     owner = "microsoft";
     repo = "DirectX-Headers";
     rev = "v${version}";
-    hash = "sha256-A+nOH7/xDcjVTWKduJs2qWZOos/PxJTwKuqMdMsxaZ8=";
+    hash = "sha256-QicnDClO7bceU/aLHjrpUtCBU58PSAW6Ef3RG6qrZw0=";
   };
 
   nativeBuildInputs = [
