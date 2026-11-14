From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskwatch: 0.7.1 -> 0.7.2
Date: Sat, 14 Nov 2026 06:01:23 +0000
Message-ID: <587979.patch.1550e8edb1f6@nixpkgs.nixlore.dev>
In-Reply-To: <587979@nixpkgs.nixlore.dev>
References: <587979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587979/commits/1550e8edb1f64e808c49e0c7e40f86b86d9ba601
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index bb428987d4c0..18fedae1a3e1 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diskwatch";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "diskwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VhbD1NkJhT5LevzNTTFwKSslqwLc2zsT60/cZpYaX/k=";
+    hash = "sha256-Y5imQcouSiOtVjEvf7uwspvBZepo/hPZ3SAXtoCWqxo=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-5HCJblaylsjV64E2TVuO3WOvIXzSjmbta/soS4kO0oE=";
+  cargoHash = "sha256-CFE9ZfVygKeTtMn1a9GqgRFzVG8adHT1CUo5tutO1Ck=";
 
   nativeCheckInputs = [ versionCheckHook ];
 
