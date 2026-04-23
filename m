From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dpdk: 25.07 -> 25.11.1
Date: Thu, 23 Apr 2026 16:53:30 +0000
Message-ID: <512837.patch.06d913968f51@nixpkgs.nixlore.dev>
In-Reply-To: <512837@nixpkgs.nixlore.dev>
References: <512837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512837/commits/06d913968f5178a24278de96eb045f84f8a27924
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 3c3a66aa8ff5..19f57c79b7b8 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dpdk";
-  version = "25.07";
+  version = "25.11.1";
 
   src = fetchurl {
     url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
-    sha256 = "sha256-aIbL7cNQu4y+80fRA2fWJZ42Q1Yn+7J9V4rb3A07QQ0=";
+    sha256 = "sha256-pk0v0/SPOEakeQ13sdpTkNY+B3H8BApx4va/kCB8eTo=";
   };
 
   nativeBuildInputs = [
