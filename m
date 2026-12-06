From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskwatch: 0.7.2 -> 0.7.3
Date: Sun, 06 Dec 2026 02:47:55 +0000
Message-ID: <598176.patch.b008c4c86677@nixpkgs.nixlore.dev>
In-Reply-To: <598176@nixpkgs.nixlore.dev>
References: <598176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598176/commits/b008c4c86677f2e5b92bf2875d72aaf37095322a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index 18fedae1a3e1..473b4cc7d9e6 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diskwatch";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "diskwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y5imQcouSiOtVjEvf7uwspvBZepo/hPZ3SAXtoCWqxo=";
+    hash = "sha256-X5/LMMHxlgATpzNwpn8Ss37RnMyqvbnDwQFQIWBzRTg=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-CFE9ZfVygKeTtMn1a9GqgRFzVG8adHT1CUo5tutO1Ck=";
+  cargoHash = "sha256-ini9bO7co5kt1Dd62iVk08VB0gG/t1AWwddugsyIKyA=";
 
   nativeCheckInputs = [ versionCheckHook ];
 
