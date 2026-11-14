From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslscan: 2.2.3 -> 2.2.4
Date: Sat, 14 Nov 2026 19:08:06 +0000
Message-ID: <588308.patch.db661ef687e3@nixpkgs.nixlore.dev>
In-Reply-To: <588308@nixpkgs.nixlore.dev>
References: <588308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588308/commits/db661ef687e3710a0baef4de9f0e9a7ce00c027b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslscan/package.nix b/pkgs/by-name/ss/sslscan/package.nix
index d2b1bda52e03..1e4220e7cf11 100644
--- a/pkgs/by-name/ss/sslscan/package.nix
+++ b/pkgs/by-name/ss/sslscan/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslscan";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "rbsec";
     repo = "sslscan";
     tag = finalAttrs.version;
-    hash = "sha256-kAVDTg5UGH/fV/UxSBg0x2iqDMKpj+hyMfSB+jNJHBU=";
+    hash = "sha256-P73uxrC5HYbZkK5CAVdAMFDUF1C84i661UeqdhF6ry4=";
   };
 
   buildInputs = [
