From: "Vo Van Nghia" <git@vnghia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] keepassxc: fix typo chromium native messaging
Date: Sat, 31 Oct 2026 03:21:30 +0000
Message-ID: <581250.patch.7964a77b0c1b@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/7964a77b0c1b67cadc05c1508f0c2183f18fee4e
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fa0e9097318357459c49a00864dbcca2c257ef4)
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
