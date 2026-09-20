From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: Remove old entries from Chromium allowed_origins
Date: Sun, 20 Sep 2026 11:23:59 +0000
Message-ID: <565212.patch.5a51dc9c15dd@nixpkgs.nixlore.dev>
In-Reply-To: <565212@nixpkgs.nixlore.dev>
References: <565212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565212/commits/5a51dc9c15dd1c79992ba8a6cbcae11940237573
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These appear to be old/dev/retracted versions of the Chromium extension
and should not be used.
---
 pkgs/by-name/ch/chipass/chromium-native-messaging-host.json | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json b/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
index cee1cedd0754..790d2e2d97ae 100644
--- a/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
+++ b/pkgs/by-name/ch/chipass/chromium-native-messaging-host.json
@@ -4,8 +4,6 @@
     "path": "@out@/bin/ChiPass-proxy",
     "type": "stdio",
     "allowed_origins": [
-        "chrome-extension://iopaggbpplllidnfmcghoonnokmjoicf/",
-        "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/",
-        "chrome-extension://pdffhmdngciaglkoonimfcmckehcpafo/"
+        "chrome-extension://oboonakemofpalcgghocfoadofidjkkk/"
     ]
 }
