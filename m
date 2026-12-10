From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.lednetwf_ble: 3.0.0 -> 3.0.1
Date: Thu, 10 Dec 2026 23:13:15 +0000
Message-ID: <600548.patch.133e85e3de7b@nixpkgs.nixlore.dev>
In-Reply-To: <600548@nixpkgs.nixlore.dev>
References: <600548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600548/commits/133e85e3de7bc9ff16f5ab8d8b691ba5ebbe9577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/lednetwf_ble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
index 2c6d31265b60..125fc385af98 100644
--- a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 let
-  version = "3.0.0";
+  version = "3.0.1";
 in
 buildHomeAssistantComponent {
   owner = "8none1";
@@ -19,7 +19,7 @@ buildHomeAssistantComponent {
     owner = "8none1";
     repo = "lednetwf_ble";
     tag = "v${version}";
-    hash = "sha256-k1LnApegpabP7Aba1iCKpbja6wO+LZU8auA00DrxJxU=";
+    hash = "sha256-frCpT6LvVG3cPpJe3w/gVVeKTW3kEiaTaA3qQtyv0bA=";
   };
 
   dependencies = [
