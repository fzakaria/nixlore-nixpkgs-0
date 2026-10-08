From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwinfo: 25.5 -> 26.0
Date: Thu, 08 Oct 2026 15:47:22 +0000
Message-ID: <571772.patch.6565208d4cb3@nixpkgs.nixlore.dev>
In-Reply-To: <571772@nixpkgs.nixlore.dev>
References: <571772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571772/commits/6565208d4cb33753f81cfe49ce1fb784ee82bd19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 09c4d8126b3c..196261c9ac3d 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hwinfo";
-  version = "25.5";
+  version = "26.0";
 
   src = fetchFromGitHub {
     owner = "opensuse";
     repo = "hwinfo";
     rev = finalAttrs.version;
-    hash = "sha256-8IzggH+ANAJWP+fxKuE2pI4jc6H23t18W67aeqfzu7M=";
+    hash = "sha256-YuSwIF5JwI3NLpn3hCM2x6rGNH+sNN9lz5sQ8sdQOBw=";
   };
 
   nativeBuildInputs = [
