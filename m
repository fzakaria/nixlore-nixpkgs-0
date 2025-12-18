From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnbd: 1.22.5 -> 1.24.0
Date: Thu, 18 Dec 2025 17:27:42 +0000
Message-ID: <472112.patch.76a9f15d3058@nixpkgs.nixlore.dev>
In-Reply-To: <472112@nixpkgs.nixlore.dev>
References: <472112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472112/commits/76a9f15d3058ebba675a07797967fd8032b88ff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index f16c78c48c10..e9a46d987edc 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libnbd";
-  version = "1.22.5";
+  version = "1.24.0";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor version}-stable/libnbd-${version}.tar.gz";
-    hash = "sha256-y/Ria/R8jC+Zu5bHnlqM7JozNzyt6i/Bu/4E5uFbbjw=";
+    hash = "sha256-9b2v1mGN3iPwcYrVlNY4kKbm2Mqh5LAPOkNccAQX5u8=";
   };
 
   nativeBuildInputs = [
