From: "Techtix0" <techtix0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix: version
Date: Thu, 24 Jul 2025 23:34:18 +0000
Message-ID: <428181.patch.2773ad079c78@nixpkgs.nixlore.dev>
In-Reply-To: <428181@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181/commits/2773ad079c78aaee4ee8d943c55c98bc73c98ed9
X-GitHub-Login: Techtix0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z-/z-library/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/z-/z-library/package.nix b/pkgs/by-name/z-/z-library/package.nix
index efeca8db97d0..a34867de5c7a 100644
--- a/pkgs/by-name/z-/z-library/package.nix
+++ b/pkgs/by-name/z-/z-library/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "z-library";
-  version = "2.4.3-unstable-2025-07-26";
+  version = "2.4.3";
 
   src = fetchurl {
     url = "https://s3proxy.cdn-zlib.sk/te_public_files/soft/linux/zlibrary-setup-latest.deb";
