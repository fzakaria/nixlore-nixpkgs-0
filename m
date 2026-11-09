From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.4.1 -> 3.5.2
Date: Mon, 09 Nov 2026 17:00:44 +0000
Message-ID: <585580.patch.653e1c44d2fc@nixpkgs.nixlore.dev>
In-Reply-To: <585580@nixpkgs.nixlore.dev>
References: <585580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585580/commits/653e1c44d2fc0326fa3f1bcdcad3e3bc0fdb74c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 16efc87dcac1..39ba2c787bf4 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.4.1";
+  version = "3.5.2";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-6ZAnqlJUGL9PW/Ng1eM3Y5LFxRmoSp+BWxXcagiFhvg=";
+    hash = "sha256-JJjnbcTkVrpSCODbu7k7CYU3mJfUQYcp3PyglYmaZRk=";
   };
 
   nativeBuildInputs = [
