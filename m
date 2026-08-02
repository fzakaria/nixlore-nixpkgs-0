From: "Vo Van Nghia" <git@vnghia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] keepassxc: fix typo chromium native messaging
Date: Sun, 02 Aug 2026 22:05:02 +0000
Message-ID: <548595.patch.7fa0e9097318@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/7fa0e9097318357459c49a00864dbcca2c257ef4
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json b/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json
index 34fca93f94eb..30e233794173 100644
--- a/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json
+++ b/pkgs/by-name/ke/keepassxc/chromium-native-messaging-host.json
@@ -3,7 +3,7 @@
     "description": "KeePassXC integration with native messaging support",
     "path": "@out@/bin/keepassxc-proxy",
     "type": "stdio",
-    "allowed_extensions": [
+    "allowed_origins": [
         "chrome-extension://iopaggbpplllidnfmcghoonnokmjoicf/",
         "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/",
         "chrome-extension://pdffhmdngciaglkoonimfcmckehcpafo/"
