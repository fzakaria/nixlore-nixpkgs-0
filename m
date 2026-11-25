From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] htslib: 1.24 -> 1.25
Date: Wed, 25 Nov 2026 07:59:51 +0000
Message-ID: <592916.patch.adc61de91d8e@nixpkgs.nixlore.dev>
In-Reply-To: <592916@nixpkgs.nixlore.dev>
References: <592916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592916/commits/adc61de91d8ef5a40570f400ef2fe50a1b487625
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htslib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index 9422291194ba..c6683fb7fa7f 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htslib";
-  version = "1.24";
+  version = "1.25";
 
   src = fetchurl {
     url = "https://github.com/samtools/htslib/releases/download/${finalAttrs.version}/htslib-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-KKjeGROBx6l6NWdc6sdvoeqV57Z41qLp1gCnh05Ad94=";
+    hash = "sha256-FYwnHk4phrst0RKDtkDtwQxWaVspPfd6EJzplIAwNzA=";
   };
 
   buildInputs = [
