From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apk-info: 1.0.13 -> 1.1.1
Date: Tue, 10 Nov 2026 01:59:41 +0000
Message-ID: <585854.patch.eae81ee11e05@nixpkgs.nixlore.dev>
In-Reply-To: <585854@nixpkgs.nixlore.dev>
References: <585854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585854/commits/eae81ee11e05f9f59642006aac11bffda01d68db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apk-info/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apk-info/package.nix b/pkgs/by-name/ap/apk-info/package.nix
index 1507cdd96f9f..c0b55921ad15 100644
--- a/pkgs/by-name/ap/apk-info/package.nix
+++ b/pkgs/by-name/ap/apk-info/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "apk-info";
-  version = "1.0.13";
+  version = "1.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "delvinru";
     repo = "apk-info";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+ToIYtzbC6xYrmGHbbCDifqe0IMUevW92aKhoCf9r3k=";
+    hash = "sha256-hsLR4y3aiFF8whlC6QI0BvM5725viZHsbeQTrzoR9QI=";
   };
 
-  cargoHash = "sha256-6BP9O4J21I2Pi9Fa0DuzD5wljgGVwsfoDDNyoQQ2dLQ=";
+  cargoHash = "sha256-jRy+GuKlCIkgWCE24x8YXRR69Bc82tgDryU3PiT7Ehc=";
 
   nativeBuildInputs = [ python3 ];
 
