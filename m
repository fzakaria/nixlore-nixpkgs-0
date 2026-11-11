From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allure: 2.46.1 -> 2.46.2
Date: Wed, 11 Nov 2026 02:14:34 +0000
Message-ID: <586522.patch.67d733cf2f55@nixpkgs.nixlore.dev>
In-Reply-To: <586522@nixpkgs.nixlore.dev>
References: <586522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586522/commits/67d733cf2f55e6d71e826ca532e98ca416c713cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allure/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/allure/package.nix b/pkgs/by-name/al/allure/package.nix
index 4af64c724290..c796ec931aa6 100644
--- a/pkgs/by-name/al/allure/package.nix
+++ b/pkgs/by-name/al/allure/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "allure";
-  version = "2.46.1";
+  version = "2.46.2";
 
   src = fetchurl {
     url = "https://github.com/allure-framework/allure2/releases/download/${finalAttrs.version}/allure-${finalAttrs.version}.tgz";
-    hash = "sha256-N0KBZPMQyNE3z90sOiXQSbIzJh3asT4b1N/XYntcv40=";
+    hash = "sha256-gwIeLALpo0h98knve79RwbnyO3Ir0ojG0XhWCTA+Dfg=";
   };
 
   dontConfigure = true;
