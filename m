From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdk: 1.3.0 -> 1.3.1
Date: Fri, 26 Sep 2025 00:52:46 +0000
Message-ID: <446201.patch.ca8e98d584fb@nixpkgs.nixlore.dev>
In-Reply-To: <446201@nixpkgs.nixlore.dev>
References: <446201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446201/commits/ca8e98d584fbe2365be69e9c693a97eb1defc3ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdk/package.nix b/pkgs/by-name/md/mdk/package.nix
index 9f2acbcdf266..533d250b21d3 100644
--- a/pkgs/by-name/md/mdk/package.nix
+++ b/pkgs/by-name/md/mdk/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "gnu-mdk";
-  version = "1.3.0";
+  version = "1.3.1";
   src = fetchurl {
     url = "mirror://gnu/mdk/v${version}/mdk-${version}.tar.gz";
-    sha256 = "0bhk3c82kyp8167h71vdpbcr852h5blpnwggcswqqwvvykbms7lb";
+    sha256 = "sha256-67ljk4xojBUP9qrtwp8w0JAgoeMdVbMMIQHwh3NRbRk=";
   };
   nativeBuildInputs = [
     pkg-config
