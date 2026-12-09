From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starsector: 0.98.5a-RC9 -> 0.98.5a-RC10
Date: Wed, 09 Dec 2026 15:32:54 +0000
Message-ID: <599882.patch.ee6455a306f3@nixpkgs.nixlore.dev>
In-Reply-To: <599882@nixpkgs.nixlore.dev>
References: <599882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599882/commits/ee6455a306f3df0d359ceee5ec1135e53271a8a1
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7517aa15970f91d30758f64728ea3745832ad998)
---
 pkgs/by-name/st/starsector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 359461306400..8ecdb873f4a9 100644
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
