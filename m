From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock: 2.15 -> 2.16
Date: Wed, 05 Nov 2025 00:51:18 +0000
Message-ID: <458666.patch.e4cadcc91fa9@nixpkgs.nixlore.dev>
In-Reply-To: <458666@nixpkgs.nixlore.dev>
References: <458666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458666/commits/e4cadcc91fa9ef601e5120c0aa1f50c2901d9fe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/lock.nix b/pkgs/applications/window-managers/i3/lock.nix
index 80598af4659b..a52db35a3a22 100644
--- a/pkgs/applications/window-managers/i3/lock.nix
+++ b/pkgs/applications/window-managers/i3/lock.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "i3lock";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchFromGitHub {
     owner = "i3";
     repo = "i3lock";
     rev = version;
-    sha256 = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
+    sha256 = "sha256-keTHSNWEtnMfwUWT6EN0Zq0Yr54R6ywmfmfIPQBzGBs=";
   };
 
   separateDebugInfo = true;
