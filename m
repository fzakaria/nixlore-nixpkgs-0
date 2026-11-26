From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tevent: 0.17.2 -> 0.17.4
Date: Thu, 26 Nov 2026 04:24:42 +0000
Message-ID: <593431.patch.8e3c8173a288@nixpkgs.nixlore.dev>
In-Reply-To: <593431@nixpkgs.nixlore.dev>
References: <593431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593431/commits/8e3c8173a28867ecea2c2a60f475fc548d9d6317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tevent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tevent/package.nix b/pkgs/by-name/te/tevent/package.nix
index b0a064d39480..9a3dd5db9b14 100644
--- a/pkgs/by-name/te/tevent/package.nix
+++ b/pkgs/by-name/te/tevent/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tevent";
-  version = "0.17.2";
+  version = "0.17.4";
 
   src = fetchurl {
     url = "mirror://samba/tevent/tevent-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-5TsawojQF9Zt3gRxzUKagGFo7PBxedfwGVcten4F8NY=";
+    sha256 = "sha256-/+Xv8Ewm+6T3EJQmNaTlIPkADJbPGtDHyrFqUW2TyFI=";
   };
 
   nativeBuildInputs = [
