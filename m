From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud32.packages.apps.recognize: init at 10.0.0
Date: Fri, 15 Aug 2025 22:01:09 +0000
Message-ID: <434090.patch.6279d1053811@nixpkgs.nixlore.dev>
In-Reply-To: <434090@nixpkgs.nixlore.dev>
References: <434090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434090/commits/6279d10538111e7411854722a0fc5e2c6efb5e16
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 2159c1132dd3..395063e71ec9 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -16,6 +16,11 @@
 }:
 let
   latestVersionForNc = {
+    "32" = {
+      version = "10.0.0";
+      appHash = "sha256-kNFI3TggBg7i2V95+/ok8Z7hs4zx27P9ylS4Eanc/6M=";
+      modelHash = "sha256-8CKAtael+L/D4/C35sdNHsTzn7DoTblHEYotdLMEpvw=";
+    };
     "31" = {
       version = "9.0.3";
       appHash = "sha256-G7SDE72tszifozfT3vNxHW6WmMqQKhrSayQVANQaMbs=";
