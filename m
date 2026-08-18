From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exifprobe: 2.0.1-unstable-2018-06-19 -> 2.0.1
Date: Tue, 18 Aug 2026 14:05:10 +0000
Message-ID: <553934.patch.f3e697cbeff2@nixpkgs.nixlore.dev>
In-Reply-To: <553934@nixpkgs.nixlore.dev>
References: <553934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553934/commits/f3e697cbeff2168db3036acbb160fb46c1c20133
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exifprobe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exifprobe/package.nix b/pkgs/by-name/ex/exifprobe/package.nix
index 584eb2abf667..e81cc64cf91a 100644
--- a/pkgs/by-name/ex/exifprobe/package.nix
+++ b/pkgs/by-name/ex/exifprobe/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "exifprobe";
-  version = "2.0.1-unstable-2018-06-19";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "hfiguiere";
