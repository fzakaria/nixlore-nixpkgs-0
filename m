From: "horizon" <horizon@horizon-btc.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin-knots: 29.4.2.knots20260508 -> 29.5.knots20260508
Date: Tue, 17 Nov 2026 14:00:03 +0000
Message-ID: <589525.patch.b9f5260abe17@nixpkgs.nixlore.dev>
In-Reply-To: <589525@nixpkgs.nixlore.dev>
References: <589525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589525/commits/b9f5260abe17f6df75327380ef46c3efd06dba37
X-GitHub-Login: Horizon-btc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcoin-knots/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitcoin-knots/package.nix b/pkgs/by-name/bi/bitcoin-knots/package.nix
index 57844bceb964..37c3991aad20 100644
--- a/pkgs/by-name/bi/bitcoin-knots/package.nix
+++ b/pkgs/by-name/bi/bitcoin-knots/package.nix
@@ -35,12 +35,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "bitcoin-knots" else "bitcoind-knots";
-  version = "29.4.2.knots20260508";
+  version = "29.5.knots20260508";
 
   src = fetchurl {
     url = "https://bitcoinknots.org/files/29.x/${finalAttrs.version}/bitcoin-${finalAttrs.version}.tar.gz";
     # hash retrieved from signed SHA256SUMS
-    hash = "sha256-EcC5moK4scnCmrdtmwUHzhAXgTZldBYns/OIOkwven8=";
+    hash = "sha256-ZubqgPMhu48gcYXPwD9lrAHggGaN3Q5ZJ646ymxGMG4=";
   };
 
   nativeBuildInputs = [
@@ -85,18 +85,18 @@ stdenv.mkDerivation (finalAttrs: {
       publicKeys = fetchFromGitHub {
         owner = "bitcoinknots";
         repo = "guix.sigs";
-        rev = "da0adcba7ebe5f9e207810c967e3a7b5e6fe6658";
-        sha256 = "sha256-IEk3w5ofPYgw6cmgqEw/Kb+q2xpzrptvNgfwH7h4zEM=";
+        rev = "76ef6d71e4c26d466315308bf67cd443be73d141";
+        sha256 = "sha256-Gu0YfsixG1U2HlLErLb3U04diZwj5YxQ/Zjc/L+AxcA=";
       };
 
       checksums = fetchurl {
         url = "https://bitcoinknots.org/files/${majorVersion}.x/${finalAttrs.version}/SHA256SUMS";
-        hash = "sha256-kL0XUF03uSt6w8VabXEJuUFclnEdBLkEHjez/GdVf2c=";
+        hash = "sha256-geGmyQsYfdLhAzz0zSFeac7bzu4E12gK6YLnwSXHmE4=";
       };
 
       signatures = fetchurl {
         url = "https://bitcoinknots.org/files/${majorVersion}.x/${finalAttrs.version}/SHA256SUMS.asc";
-        hash = "sha256-ULDiGSMdNXSmS8LXSyUp2QQl+HGWaz3VJ0XWU+up7zg=";
+        hash = "sha256-bh0PW1O8WuBhtINh6LNNasMsMCG9OLt8XE6lUTCNJkQ=";
       };
 
       verifyBuilderKeys =
