From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpdk: 25.07 -> 25.11
Date: Mon, 01 Dec 2025 01:09:44 +0000
Message-ID: <466699.patch.1a21b7653c60@nixpkgs.nixlore.dev>
In-Reply-To: <466699@nixpkgs.nixlore.dev>
References: <466699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466699/commits/1a21b7653c60d46300b33326a25bf5852b941c09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 990dc77f9935..0ae90d25efdc 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dpdk";
-  version = "25.07";
+  version = "25.11";
 
   src = fetchurl {
     url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
-    sha256 = "sha256-aIbL7cNQu4y+80fRA2fWJZ42Q1Yn+7J9V4rb3A07QQ0=";
+    sha256 = "sha256-UukNKlMe897QKDvZGryUmAaY8fZHH6CWWKAhfPZglSY=";
   };
 
   nativeBuildInputs = [
