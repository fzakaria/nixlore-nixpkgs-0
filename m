From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsoap: 2.8.144 -> 2.8.145
Date: Thu, 22 Oct 2026 14:31:33 +0000
Message-ID: <577403.patch.70b5798b29e1@nixpkgs.nixlore.dev>
In-Reply-To: <577403@nixpkgs.nixlore.dev>
References: <577403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577403/commits/70b5798b29e1fb6bd2a18ff5c26f5cf5919f9c9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gs/gsoap/package.nix b/pkgs/by-name/gs/gsoap/package.nix
index 47687472ad53..5071a6c704ea 100644
--- a/pkgs/by-name/gs/gsoap/package.nix
+++ b/pkgs/by-name/gs/gsoap/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gsoap";
-  version = "2.8.144";
+  version = "2.8.145";
 
   src = fetchurl {
     url = "mirror://sourceforge/gsoap2/gsoap_${finalAttrs.version}.zip";
-    hash = "sha256-uYGBj7vUv59vT+rAMTaAD24Wp9C3UVkk/3omYcom5YE=";
+    hash = "sha256-F2dn4kQ/NYYEgQggnZQkpxsK57omWGVYeKtRPt7B7t4=";
   };
 
   buildInputs = [
