From: "horizon" <horizon@horizon-btc.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin-knots: 29.4.2.knots20260508 -> 29.5.1.knots20260508
Date: Tue, 01 Dec 2026 11:19:42 +0000
Message-ID: <596065.patch.6f66e3e44653@nixpkgs.nixlore.dev>
In-Reply-To: <596065@nixpkgs.nixlore.dev>
References: <596065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596065/commits/6f66e3e446537b7ac31cf0e9b45552b99ba24a37
X-GitHub-Login: Horizon-btc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcoin-knots/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitcoin-knots/package.nix b/pkgs/by-name/bi/bitcoin-knots/package.nix
index 57844bceb964..6691268fbb1d 100644
--- a/pkgs/by-name/bi/bitcoin-knots/package.nix
+++ b/pkgs/by-name/bi/bitcoin-knots/package.nix
@@ -35,12 +35,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "bitcoin-knots" else "bitcoind-knots";
-  version = "29.4.2.knots20260508";
+  version = "29.5.1.knots20260508";
 
   src = fetchurl {
     url = "https://bitcoinknots.org/files/29.x/${finalAttrs.version}/bitcoin-${finalAttrs.version}.tar.gz";
     # hash retrieved from signed SHA256SUMS
-    hash = "sha256-EcC5moK4scnCmrdtmwUHzhAXgTZldBYns/OIOkwven8=";
+    hash = "sha256-53roT9fEYBAq0J+V/jF0pNHMvN4/EIhfNsAvyR6opFw=";
   };
 
   nativeBuildInputs = [
@@ -85,18 +85,18 @@ stdenv.mkDerivation (finalAttrs: {
       publicKeys = fetchFromGitHub {
         owner = "bitcoinknots";
         repo = "guix.sigs";
-        rev = "da0adcba7ebe5f9e207810c967e3a7b5e6fe6658";
-        sha256 = "sha256-IEk3w5ofPYgw6cmgqEw/Kb+q2xpzrptvNgfwH7h4zEM=";
+        rev = "74518424c7c798486d43b463f107b8287fbb0ebd";
+        sha256 = "sha256-AjRlWoQMZx6MQ/qPGsL+7RHy7tQ+w9PHDZ67z7mhBS0=";
       };
 
       checksums = fetchurl {
         url = "https://bitcoinknots.org/files/${majorVersion}.x/${finalAttrs.version}/SHA256SUMS";
-        hash = "sha256-kL0XUF03uSt6w8VabXEJuUFclnEdBLkEHjez/GdVf2c=";
+        hash = "sha256-s1y/nn3Ex+t4uul5o/vLirUxV74pEymWzk6wfxDctig=";
       };
 
       signatures = fetchurl {
         url = "https://bitcoinknots.org/files/${majorVersion}.x/${finalAttrs.version}/SHA256SUMS.asc";
-        hash = "sha256-ULDiGSMdNXSmS8LXSyUp2QQl+HGWaz3VJ0XWU+up7zg=";
+        hash = "sha256-o6/PtoDuehoPh/R/hSZbOQNd+4YAbhlSpd6RQUJNIwY=";
       };
 
       verifyBuilderKeys =
