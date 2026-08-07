From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/esphome: add maintainer tmarkus
Date: Fri, 07 Aug 2026 17:15:22 +0000
Message-ID: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245/commits/b318cffd3b33481b95bf506f7c424eec0df2c55f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/esphome.nix | 5 ++++-
 nixos/tests/esphome.nix                            | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index 13403d36cb8c..12d5aad46d3b 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -43,7 +43,10 @@ let
     ++ cfg.extraArgs;
 in
 {
-  meta.maintainers = with maintainers; [ oddlama ];
+  meta.maintainers = with maintainers; [
+    oddlama
+    tmarkus
+  ];
 
   options.services.esphome = {
     enable = mkEnableOption "ESPHome Device Builder, for making custom firmwares for ESP32/ESP8266";
diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
index bc3b77ae93d5..ede69a24b583 100644
--- a/nixos/tests/esphome.nix
+++ b/nixos/tests/esphome.nix
@@ -7,7 +7,10 @@ let
 in
 {
   name = "esphome";
-  meta.maintainers = with lib.maintainers; [ oddlama ];
+  meta.maintainers = with lib.maintainers; [
+    oddlama
+    tmarkus
+  ];
 
   nodes = {
     esphomeTcp =
