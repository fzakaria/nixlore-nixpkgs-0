From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-bless: 0.4.3 -> 0.4.4
Date: Wed, 24 Jun 2026 16:11:09 +0000
Message-ID: <534992.patch.ae158215af6b@nixpkgs.nixlore.dev>
In-Reply-To: <534992@nixpkgs.nixlore.dev>
References: <534992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534992/commits/ae158215af6b1d5d002a4f5af0146096a2a19071
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-bless/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-bless/package.nix b/pkgs/by-name/as/asahi-bless/package.nix
index bcefdf640e23..fbf7aecda13e 100644
--- a/pkgs/by-name/as/asahi-bless/package.nix
+++ b/pkgs/by-name/as/asahi-bless/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asahi-bless";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JBd1YPTJ2ZqcGZ+FTGR2hqXWYd+kJ/0snWrn4uEpXWg=";
+    hash = "sha256-JU9NfBrOqZaMqaohUc+WsNWZwQVtvDSXY94d0dSFie4=";
   };
 
-  cargoHash = "sha256-DN5PRUO0M0/ExIkuR+Iwk3SW1jzIaFnzvLOBuFoJ360=";
+  cargoHash = "sha256-jniE+vafrc5k7xCsTHod/9oZQKro5Qm2oPXveie47cc=";
   cargoDepsName = finalAttrs.pname;
 
   passthru = {
