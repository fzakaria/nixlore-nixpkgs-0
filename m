From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/hardened/patches/6.12: v6.12.66-hardened1 -> v6.12.69-hardened1
Date: Fri, 13 Feb 2026 13:04:19 +0000
Message-ID: <490108.patch.51a32a97eafa@nixpkgs.nixlore.dev>
In-Reply-To: <490108@nixpkgs.nixlore.dev>
References: <490108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490108/commits/51a32a97eafa241878ceb798d766f46c06a50d22
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d75ec717aa566eeaf61588aea4ec1bca276133d)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index eea3b26bc9ce..bcda85c9fcc3 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -2,11 +2,11 @@
     "6.12": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-v6.12.66-hardened1.patch",
-            "sha256": "056zy8yk98v639qpap5ym2k7iy4lsx7kglnqz540zgw012289f5h",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.66-hardened1/linux-hardened-v6.12.66-hardened1.patch"
+            "name": "linux-hardened-v6.12.69-hardened1.patch",
+            "sha256": "15zgha5qvn8a6ibx4b8mn5bwsm9z4xnpx3kz49ncpnk3iagcr2vw",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.69-hardened1/linux-hardened-v6.12.69-hardened1.patch"
         },
-        "sha256": "1bvfadb5149sh927f8cbr1rnypn7v0h6znjdrc1mmc30q2hrff5s",
-        "version": "6.12.66"
+        "sha256": "0rbnbynhm7w4ig8snq97px4ljr5k4zq1a97jqhwk4w0qy9bkcjab",
+        "version": "6.12.69"
     }
 }
