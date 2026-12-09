From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starsector: 0.98.5a-RC9 -> 0.98.5a-RC10
Date: Wed, 09 Dec 2026 11:13:08 +0000
Message-ID: <599784.patch.7517aa15970f@nixpkgs.nixlore.dev>
In-Reply-To: <599784@nixpkgs.nixlore.dev>
References: <599784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599784/commits/7517aa15970f91d30758f64728ea3745832ad998
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starsector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 64a5f31de5e2..1bf4778555c6 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -17,11 +17,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "starsector";
-  version = "0.98.5a-RC9";
+  version = "0.98.5a-RC10";
 
   src = fetchzip {
     url = "https://f005.backblazeb2.com/file/fractalsoftworks/release/starsector_linux-${version}.zip";
-    sha256 = "sha256-9OevINVphu5ZKcOPFxiXVYo5uqfsgO1bRBYUau5BH2c=";
+    sha256 = "sha256-7s20fYGcgBFtH8uaNxyvZYtkt9Dz66brcpbkI/nnrqw=";
   };
 
   nativeBuildInputs = [
