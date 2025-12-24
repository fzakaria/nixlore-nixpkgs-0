From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux/hardened/patches/6.17: init at v6.17.11-hardened1
Date: Wed, 24 Dec 2025 08:33:20 +0000
Message-ID: <473807.patch.430af704437c@nixpkgs.nixlore.dev>
In-Reply-To: <473807@nixpkgs.nixlore.dev>
References: <473807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473807/commits/430af704437cd2cdcb862658a4ce89980946e9cf
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index a9f25ffb9eb3..8d62a5d0f9bf 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -8,5 +8,15 @@
         },
         "sha256": "0d8pbx0j5g2ag4im5k3dcqiwp5jxjja29p195zqpd1jj0m8p8s8s",
         "version": "6.12.61"
+    },
+    "6.17": {
+        "patch": {
+            "extra": "-hardened1",
+            "name": "linux-hardened-v6.17.11-hardened1.patch",
+            "sha256": "1ayg4k8g33zljvl71xq491hk8rx2rp5ssbdknjqqfz4ap82csyn3",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.17.11-hardened1/linux-hardened-v6.17.11-hardened1.patch"
+        },
+        "sha256": "0zi5mw6953iic9hwx78bjww81mcpb9y2sj5dgf819w9506pihjwk",
+        "version": "6.17.11"
     }
 }
