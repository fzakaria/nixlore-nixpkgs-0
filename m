From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trillian-im: 6.3.0.1 -> 6.3.0.2
Date: Sun, 03 Aug 2025 16:47:19 +0000
Message-ID: <430693.patch.6cf0fe8aa7ae@nixpkgs.nixlore.dev>
In-Reply-To: <430693@nixpkgs.nixlore.dev>
References: <430693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430693/commits/6cf0fe8aa7ae9c312ff8c96d7201eb6465b89db9
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trillian-im/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index 883c38ebf239..22e3143a372d 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation rec {
   pname = "trillian-im";
-  version = "6.3.0.1";
+  version = "6.3.0.2";
 
   src = fetchurl {
     url = "https://www.trillian.im/get/linux/6.3/trillian_${version}_amd64.deb";
-    sha256 = "42e3466ee236ac2644907059f0961eba3a6ed6b6156afb2c57f54ebe6065ac6f";
+    hash = "sha256-5QvvAld9IC+6DAWVsyT6BoyKx+0WUA+UC8q1RBnwjqg=";
   };
 
   nativeBuildInputs = [
