From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxhash: set __structuredAttrs and strictDeps
Date: Sat, 18 Apr 2026 15:09:45 +0000
Message-ID: <511168.patch.d1d424dee179@nixpkgs.nixlore.dev>
In-Reply-To: <511168@nixpkgs.nixlore.dev>
References: <511168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511168/commits/d1d424dee179feeca445ec61ff84d8cd0ce9d584
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxhash/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xx/xxhash/package.nix b/pkgs/by-name/xx/xxhash/package.nix
index 678e9d1c1864..533f638305f6 100644
--- a/pkgs/by-name/xx/xxhash/package.nix
+++ b/pkgs/by-name/xx/xxhash/package.nix
@@ -8,6 +8,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "xxhash";
   version = "0.8.3";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Cyan4973";
@@ -35,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Cyan4973/xxHash";
     license = with lib.licenses; [
       bsd2
-      gpl2
+      gpl2Plus
     ];
     mainProgram = "xxhsum";
     maintainers = [ ];
