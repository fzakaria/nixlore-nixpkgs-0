From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpop: 1.4.22 -> 1.4.23
Date: Sat, 01 Aug 2026 12:36:03 +0000
Message-ID: <548076.patch.a9da17ff87f2@nixpkgs.nixlore.dev>
In-Reply-To: <548076@nixpkgs.nixlore.dev>
References: <548076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548076/commits/a9da17ff87f29658d15a5bbe6f36a308d23e1e9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpop/package.nix b/pkgs/by-name/mp/mpop/package.nix
index d713707fefd5..011f978ac858 100644
--- a/pkgs/by-name/mp/mpop/package.nix
+++ b/pkgs/by-name/mp/mpop/package.nix
@@ -20,11 +20,11 @@ assert lib.assertOneOf "sslLibrary" sslLibrary [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpop";
-  version = "1.4.22";
+  version = "1.4.23";
 
   src = fetchurl {
     url = "https://marlam.de/mpop/releases/mpop-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-LNZKnCmlreNCkjDHBhDKS26jBfvCZPaWG12Fp6jOzUs=";
+    sha256 = "sha256-Avwv9E9iuPv0J+1tixbg03R1EZglT7HmrTbrbZqTgBc=";
   };
 
   nativeBuildInputs = [
