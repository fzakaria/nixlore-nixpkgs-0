From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] pkcrack: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:14 +0000
Message-ID: <568021.patch.2c8dcae4568f@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/2c8dcae4568fd80d08324eb9fb00ecb234c1bda5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkcrack/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pkcrack/package.nix b/pkgs/by-name/pk/pkcrack/package.nix
index aed35346da63..c6c6e93b3315 100644
--- a/pkgs/by-name/pk/pkcrack/package.nix
+++ b/pkgs/by-name/pk/pkcrack/package.nix
@@ -42,7 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Breaking PkZip-encryption";
     homepage = "https://www.unix-ag.uni-kl.de/~conrad/krypto/pkcrack.html";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "pkcrack";
       fullName = "PkCrack Non Commercial License";
       url = "https://www.unix-ag.uni-kl.de/~conrad/krypto/pkcrack/pkcrack-readme.html";
       free = false;
