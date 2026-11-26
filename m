From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datafusion-cli: 55.2.0 -> 56.0.0
Date: Thu, 26 Nov 2026 18:56:04 +0000
Message-ID: <593769.patch.a3f3a646accc@nixpkgs.nixlore.dev>
In-Reply-To: <593769@nixpkgs.nixlore.dev>
References: <593769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593769/commits/a3f3a646accc13dc23b5e017162012681a60e6dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datafusion-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datafusion-cli/package.nix b/pkgs/by-name/da/datafusion-cli/package.nix
index 5690ffe0989c..917bb678b160 100644
--- a/pkgs/by-name/da/datafusion-cli/package.nix
+++ b/pkgs/by-name/da/datafusion-cli/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datafusion-cli";
-  version = "55.2.0";
+  version = "56.0.0";
 
   src = fetchFromGitHub {
     name = "datafusion-cli-source";
     owner = "apache";
     repo = "datafusion";
     tag = finalAttrs.version;
-    hash = "sha256-YjiGxFBtb3v2yhK2qntU0qp98FKifbI/KIR1JeS+Ipk=";
+    hash = "sha256-rGwoyWSH4PkwtEwS9WCMHur3X7AfoS5XuKL7ddeCQfQ=";
   };
 
-  cargoHash = "sha256-uMZcNlO2aMdCkGNTlZ6G1adcaC8xBsgmRtees2z6Nj4=";
+  cargoHash = "sha256-RpBUkkiKudO4sxUFRsuCdsV9oae2OnM/htCDGMnZyuw=";
 
   nativeBuildInputs = [ pkg-config ];
 
