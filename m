From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/57] home-assistant-custom-lovelace-modules.button-card: 4.1.2 -> 7.0.1
Date: Wed, 07 Jan 2026 18:10:34 +0000
Message-ID: <477824.patch.0a81802909a6@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/0a81802909a6bba3e7c7aafe4e65d94b529ea66f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/custom-cards/button-card/blob/v7.0.1/CHANGELOG.md
---
 .../custom-lovelace-modules/button-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
index adab8aafae02..04d8c935ec25 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
@@ -10,18 +10,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "button-card";
-  version = "4.1.2";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "custom-cards";
     repo = "button-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ntg1sNgAehcL2fT0rP0YHzV5q6rB5p1TyFXtbZyB3Vo=";
+    hash = "sha256-UJ9DzoT0XAWTxUXtnfOrpd0MQihBw9LY7QI0TXEbUNk=";
   };
 
   offlineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-OFnsRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
+    hash = "sha256-zbuurXlIz13zCAMKOl+/VvsVHrDscNkweZG1eiqrnUM=";
   };
 
   nativeBuildInputs = [
