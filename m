From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/doc/wireless: fix comments
Date: Thu, 24 Jul 2025 13:00:05 +0000
Message-ID: <428039.patch.922185046663@nixpkgs.nixlore.dev>
In-Reply-To: <428039@nixpkgs.nixlore.dev>
References: <428039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428039/commits/922185046663945f01ce85cfb998570dbc92f246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those had been misplaced by nixfmt.

(cherry picked from commit 0f3f710c86878c769e3929692aab58f39cfbc09c)
---
 nixos/doc/manual/configuration/wireless.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/wireless.section.md b/nixos/doc/manual/configuration/wireless.section.md
index 3331935d5c17..ca581c183087 100644
--- a/nixos/doc/manual/configuration/wireless.section.md
+++ b/nixos/doc/manual/configuration/wireless.section.md
@@ -15,16 +15,16 @@ NixOS lets you specify networks for wpa_supplicant declaratively:
 ```nix
 {
   networking.wireless.networks = {
+    # SSID with no spaces or special characters
     echelon = {
-      # SSID with no spaces or special characters
       psk = "abcdefgh";
     };
+    # SSID with spaces and/or special characters
     "echelon's AP" = {
-      # SSID with spaces and/or special characters
       psk = "ijklmnop";
     };
+    # Hidden SSID
     echelon = {
-      # Hidden SSID
       hidden = true;
       psk = "qrstuvwx";
     };
