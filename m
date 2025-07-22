From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/doc/wireless: fix comments
Date: Tue, 22 Jul 2025 12:47:23 +0000
Message-ID: <427437.patch.0f3f710c8687@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437/commits/0f3f710c86878c769e3929692aab58f39cfbc09c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those had been misplaced by nixfmt.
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
