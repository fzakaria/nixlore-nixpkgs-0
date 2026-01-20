From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/hardened/patches/6.12: v6.12.61-hardened1 -> v6.12.66-hardened1
Date: Tue, 20 Jan 2026 21:19:51 +0000
Message-ID: <482078.patch.5a59339064e9@nixpkgs.nixlore.dev>
In-Reply-To: <482078@nixpkgs.nixlore.dev>
References: <482078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482078/commits/5a59339064e9ce6e8602bf03eabe710d64293fd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33de23b73524b81b8475049336f6cfdcbc049721)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index a9f25ffb9eb3..eea3b26bc9ce 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -2,11 +2,11 @@
     "6.12": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.12.61-hardened1.patch",
-            "sha256": "19imsxjwrfkw0rnjwn35inmqpaxm4bj8nrvqlxf8nxs9llb2784f",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.61-hardened1/linux-hardened-v6.12.61-hardened1.patch"
+            "name": "linux-hardened-v6.12.66-hardened1.patch",
+            "sha256": "056zy8yk98v639qpap5ym2k7iy4lsx7kglnqz540zgw012289f5h",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.66-hardened1/linux-hardened-v6.12.66-hardened1.patch"
         },
-        "sha256": "0d8pbx0j5g2ag4im5k3dcqiwp5jxjja29p195zqpd1jj0m8p8s8s",
-        "version": "6.12.61"
+        "sha256": "1bvfadb5149sh927f8cbr1rnypn7v0h6znjdrc1mmc30q2hrff5s",
+        "version": "6.12.66"
     }
 }
