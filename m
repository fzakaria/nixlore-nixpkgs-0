From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.gateway: 2026.2 -> 2026.2.2
Date: Wed, 19 Aug 2026 03:27:29 +0000
Message-ID: <554165.patch.9762a18f4d9e@nixpkgs.nixlore.dev>
In-Reply-To: <554165@nixpkgs.nixlore.dev>
References: <554165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554165/commits/9762a18f4d9ed8207f9cae4966d9044fbcc99318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/gateway.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/gateway.nix b/pkgs/applications/editors/jetbrains/ides/gateway.nix
index 05c00274511d..caed4639a6f6 100644
--- a/pkgs/applications/editors/jetbrains/ides/gateway.nix
+++ b/pkgs/applications/editors/jetbrains/ides/gateway.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.tar.gz";
-      hash = "sha256-FdjMPo4SyWAojyqKm+FFdt3f7NuEfSFvH8I2ctygxjE=";
+      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.2.tar.gz";
+      hash = "sha256-6e/5YyAdr8nRbVIUWdIsJkR3T0SiWsRggH11LanQk6g=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.tar.gz";
-      hash = "sha256-bYLMkv7/aNFyZOBLFp0SBFA44YCzFjqArTWEpJO+jmo=";
+      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.2-aarch64.tar.gz";
+      hash = "sha256-ZXRVRi2kIur+rSzs83mZ/o+hf8zjM5y00XiNM3drKM0=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2-aarch64.dmg";
-      hash = "sha256-FUus7mjiYWAiyIihEjhpEILYupLAFdjrA8xClovJU2o=";
+      url = "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2026.2.2-aarch64.dmg";
+      hash = "sha256-9MEpwoiOHyFc6lsfKDlLs1JCZ+obl2NT26C0SQLXEIs=";
     };
   };
   # update-script-end: urls
@@ -38,8 +38,8 @@ jetbrains.mkJetBrainsProduct {
   productShort = "Gateway";
 
   # update-script-start: version
-  version = "2026.2";
-  buildNumber = "262.8665.250";
+  version = "2026.2.2";
+  buildNumber = "262.10315.114";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
