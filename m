From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuchess: 6.2.11 -> 6.3.0
Date: Fri, 22 Aug 2025 12:47:15 +0000
Message-ID: <435871.patch.f4fbb606882d@nixpkgs.nixlore.dev>
In-Reply-To: <435871@nixpkgs.nixlore.dev>
References: <435871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435871/commits/f4fbb606882d44753e99b95ddabb5e04f7aa55c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuchess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuchess/package.nix b/pkgs/by-name/gn/gnuchess/package.nix
index 69e0d4f07325..dcdb488e9424 100644
--- a/pkgs/by-name/gn/gnuchess/package.nix
+++ b/pkgs/by-name/gn/gnuchess/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnuchess";
-  version = "6.2.11";
+  version = "6.3.0";
 
   src = fetchurl {
     url = "mirror://gnu/chess/gnuchess-${version}.tar.gz";
-    sha256 = "sha256-2BFA7qXGnRSwz7Y4FtS0yeGPulH1Jn3lsVOfRok56b0=";
+    sha256 = "sha256-Cze+wgmMKtaVt0Q+XXlE3G3IKE+NAfzDC9uU3QM8ojo=";
   };
 
   buildInputs = [
