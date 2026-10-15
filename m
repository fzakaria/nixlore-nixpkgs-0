From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quantlib: 1.43 -> 1.44
Date: Thu, 15 Oct 2026 05:49:28 +0000
Message-ID: <574260.patch.3ac2a2bd1e0c@nixpkgs.nixlore.dev>
In-Reply-To: <574260@nixpkgs.nixlore.dev>
References: <574260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574260/commits/3ac2a2bd1e0cf89aa9b9f65b34f78e6d3efd2427
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quantlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quantlib/package.nix b/pkgs/by-name/qu/quantlib/package.nix
index 4655b4bc9574..2d4a0df228ba 100644
--- a/pkgs/by-name/qu/quantlib/package.nix
+++ b/pkgs/by-name/qu/quantlib/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quantlib";
-  version = "1.43";
+  version = "1.44";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lballabio";
     repo = "QuantLib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Bl+Q5BKUg9WCzktaeCr9Zdw38arg3K4/wqBC8tS8ghM=";
+    hash = "sha256-cKGzThgJYGfiLPWshrQLNK89T8voG3ciSEAzFIHtPfs=";
   };
 
   nativeBuildInputs = [ cmake ];
