From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/hardened/patches/6.12: v6.12.69-hardened1 -> v6.12.74-hardened1
Date: Tue, 24 Feb 2026 15:27:37 +0000
Message-ID: <493688.patch.af7dca7522b7@nixpkgs.nixlore.dev>
In-Reply-To: <493688@nixpkgs.nixlore.dev>
References: <493688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493688/commits/af7dca7522b7919586c227b75191b7253c4ef4d9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index bcda85c9fcc3..a770fb908b5e 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -2,11 +2,11 @@
     "6.12": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.12.69-hardened1.patch",
-            "sha256": "15zgha5qvn8a6ibx4b8mn5bwsm9z4xnpx3kz49ncpnk3iagcr2vw",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.69-hardened1/linux-hardened-v6.12.69-hardened1.patch"
+            "name": "linux-hardened-v6.12.74-hardened1.patch",
+            "sha256": "1wkl2scczpzir49q1ib0wy7srfx72x385aic30l16ibi7jj88s5l",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.74-hardened1/linux-hardened-v6.12.74-hardened1.patch"
         },
-        "sha256": "0rbnbynhm7w4ig8snq97px4ljr5k4zq1a97jqhwk4w0qy9bkcjab",
-        "version": "6.12.69"
+        "sha256": "0gm1mjn203gc11dqk82fkbsr96bnwcxq4sx5khc7yhwsvjqywmiv",
+        "version": "6.12.74"
     }
 }
