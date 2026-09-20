From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chipass: Remove old entries from Chromium allowed_origins
Date: Sun, 20 Sep 2026 11:55:11 +0000
Message-ID: <565219.patch.d3cecd776fad@nixpkgs.nixlore.dev>
In-Reply-To: <565219@nixpkgs.nixlore.dev>
References: <565219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565219/commits/d3cecd776fad4d54c0bf1343025904e5816d4bee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These appear to be old/dev/retracted versions of the Chromium extension
and should not be used.

(cherry picked from commit 5a51dc9c15dd1c79992ba8a6cbcae11940237573)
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
