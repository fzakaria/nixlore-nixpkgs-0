From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] linux/hardened/patches/6.15: init at v6.15.9-hardened1
Date: Sun, 10 Aug 2025 16:20:31 +0000
Message-ID: <432561.patch.22b75542c0f4@nixpkgs.nixlore.dev>
In-Reply-To: <432561@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561/commits/22b75542c0f4d201afcfd5bd92c4309ee67e8b21
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index ca2e040f3df0..aabd62a41379 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -8,5 +8,15 @@
         },
         "sha256": "09qfpxyxi3z8cd64r2r5mxvh54a5sx8p5mk4d50y4ga2k6pa66bb",
         "version": "6.12.41"
+    },
+    "6.15": {
+        "patch": {
+            "extra": "-hardened1",
+            "name": "linux-hardened-v6.15.9-hardened1.patch",
+            "sha256": "132h0cgv8kzrlz7jprqvwcnragc2v793a759bhg0q6w3ninmncjc",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.15.9-hardened1/linux-hardened-v6.15.9-hardened1.patch"
+        },
+        "sha256": "0zcma8ycdwwzd4yci9752acsv85wh27lahclh5x2yc4jakw3lkz9",
+        "version": "6.15.9"
     }
 }
