From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] audio-mirroring: 0.1.1 -> 0.1.3
Date: Thu, 16 Apr 2026 08:19:20 +0000
Message-ID: <510525.patch.fd3b7a0d53fb@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/fd3b7a0d53fb5e66d43a7a91c301e4224fdb81d9
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audio-mirroring/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/audio-mirroring/package.nix b/pkgs/by-name/au/audio-mirroring/package.nix
index a22460e6d8bc..975a56206512 100644
--- a/pkgs/by-name/au/audio-mirroring/package.nix
+++ b/pkgs/by-name/au/audio-mirroring/package.nix
@@ -18,18 +18,18 @@
 
 stdenv.mkDerivation rec {
   pname = "audio-mirroring";
-  version = "0.1.1";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "mkg20001";
     repo = "audio-mirroring";
     tag = "v${version}";
-    hash = "sha256-f4V5ZJvXhdwqS4kx99Lr2Eb8r08PRd3T4mbRoAyyIqE=";
+    hash = "sha256-Idu15ZfY8JYVZhub0LRXYtWdiVCMVRyC3MVTX4JcbzY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-+mAdxaaQOO7AIn/o/J13FbHIvtepk8/okGxO6p6aGzI=";
+    hash = "sha256-kiDGCl3De5dhDwwCf1F38gnGtfNpAVot0G0+Gxmyyp0=";
   };
 
   nativeBuildInputs = [
