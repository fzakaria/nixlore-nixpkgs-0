From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gifsicle: 1.98 -> 1.99
Date: Wed, 25 Nov 2026 00:54:02 +0000
Message-ID: <592760.patch.4269cdbce4c2@nixpkgs.nixlore.dev>
In-Reply-To: <592760@nixpkgs.nixlore.dev>
References: <592760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592760/commits/4269cdbce4c217026daddebb18292216ed495fc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gifsicle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gifsicle/package.nix b/pkgs/by-name/gi/gifsicle/package.nix
index afd41deec654..30437f7be71d 100644
--- a/pkgs/by-name/gi/gifsicle/package.nix
+++ b/pkgs/by-name/gi/gifsicle/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gifsicle";
-  version = "1.98";
+  version = "1.99";
 
   src = fetchurl {
     url = "https://www.lcdf.org/gifsicle/gifsicle-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6dTMCBbblcZNMuefd4g22w8ffrFYaEkL0zAQTlFGtm4=";
+    hash = "sha256-whoB9nCjNvVBKxhw5abCQSUqNAij5pnSFtWL1BARrgY=";
   };
 
   buildInputs = lib.optionals gifview [
