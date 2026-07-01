From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-cloud: 0.193.0 -> 1.15.0
Date: Wed, 01 Jul 2026 09:39:18 +0000
Message-ID: <537342.patch.188d5259b68f@nixpkgs.nixlore.dev>
In-Reply-To: <537342@nixpkgs.nixlore.dev>
References: <537342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537342/commits/188d5259b68f16988068a544b825ad9cc83e7a13
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-cloud/sources.json | 22 +++++++++++-----------
 pkgs/by-name/ya/yandex-cloud/update.py    |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-cloud/sources.json b/pkgs/by-name/ya/yandex-cloud/sources.json
index d6ff1cbd5b5c..5defb98d20c1 100644
--- a/pkgs/by-name/ya/yandex-cloud/sources.json
+++ b/pkgs/by-name/ya/yandex-cloud/sources.json
@@ -1,25 +1,25 @@
 {
-  "version": "0.193.0",
+  "version": "1.15.0",
   "binaries": {
     "aarch64-darwin": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/darwin/arm64/yc",
-      "hash": "sha256-L+0KIhwBnJ3qSDRsILOE3ZLbFpi580UQhhYEnarFgaQ="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.15.0/darwin/arm64/yc",
+      "hash": "sha256-F7rTM81S4Db0hWwvd9eceh+jj2pCjTw/QkhrUfZgINQ="
     },
     "aarch64-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/linux/arm64/yc",
-      "hash": "sha256-Vf9IIZOj5kb1c5TUM4vSpwNplCnHhDE1CYd5fyagZ9s="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.15.0/linux/arm64/yc",
+      "hash": "sha256-LQctK3B/RtHi2K1hDxZYYSB9vDOtawtsR/956KHYt4I="
     },
     "i686-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/linux/386/yc",
-      "hash": "sha256-RQpyHlwy3bu9xdeLiqEuAt8WCAh6qafSaMXDGESkBEw="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.15.0/linux/386/yc",
+      "hash": "sha256-8qUlnqZp1hYMOooAQl9Rxd0BE7W0qIBlEckVjMXTz9M="
     },
     "x86_64-darwin": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/darwin/amd64/yc",
-      "hash": "sha256-k1mhTX9VtaCWDCbwwYooAOcWRB/xbSq2V0hrApVXlKE="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.15.0/darwin/amd64/yc",
+      "hash": "sha256-0RTKfss7y/2zmBIARS5M61eyth4GE6UdOdP4Tl86Dq4="
     },
     "x86_64-linux": {
-      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/0.193.0/linux/amd64/yc",
-      "hash": "sha256-gv+mlrW1uSoSzDFDAoZeQK9dr0HIhgUuvVpppuKUe24="
+      "url": "https://storage.yandexcloud.net/yandexcloud-yc/release/1.15.0/linux/amd64/yc",
+      "hash": "sha256-laIc+9y4BE5IbW8IKCZRwPh5yw9RqQHcKUHgW+cKyLQ="
     }
   }
 }
diff --git a/pkgs/by-name/ya/yandex-cloud/update.py b/pkgs/by-name/ya/yandex-cloud/update.py
index d6309118bf92..8a17fa12b3ec 100644
--- a/pkgs/by-name/ya/yandex-cloud/update.py
+++ b/pkgs/by-name/ya/yandex-cloud/update.py
@@ -79,8 +79,8 @@ for cpu, kernel in systems:
             "nix",
             "--extra-experimental-features", "nix-command",
             "hash",
-            "to-sri",
-            "--type", "sha256",
+            "convert",
+            "--hash-algo", "sha256",
             "--",
             nix_hash,
         ],
