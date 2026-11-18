From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] algol68g: 3.13.4 -> 3.14.0
Date: Wed, 18 Nov 2026 09:11:11 +0000
Message-ID: <589832.patch.29408bd774ce@nixpkgs.nixlore.dev>
In-Reply-To: <589832@nixpkgs.nixlore.dev>
References: <589832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589832/commits/29408bd774ce125e8f83faaa14757414efd6e3ee
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/algol68g/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/algol68g/package.nix b/pkgs/by-name/al/algol68g/package.nix
index 7ace455d8fc3..16f4b36ac510 100644
--- a/pkgs/by-name/al/algol68g/package.nix
+++ b/pkgs/by-name/al/algol68g/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "algol68g";
-  version = "3.13.4";
+  version = "3.14.0";
 
   src = fetchurl {
     url = "https://algol68genie.nl/algol68g-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YldGzLCOb7/qH1JkAM8hBoqyrzT2tkdWzMION+TS1Pg=";
+    hash = "sha256-TzEX0H9DFPFVGuDIZVQ0Zrz/cwnzG29YGaKXkj92Vzc=";
   };
 
   outputs = [
