From: "Leopold Johannes Meinel" <leo@meinel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] linux/hardened/patches/6.12: init at v6.12.87-hardened1
Date: Tue, 19 May 2026 10:47:45 +0000
Message-ID: <521895.patch.3343bddb715e@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/3343bddb715e311c48498cf5645156b799b7cc18
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 0967ef424bce..36f55f9ea98e 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -1 +1,12 @@
-{}
+{
+    "6.12": {
+        "patch": {
+            "extra": "-hardened1",
+            "name": "linux-hardened-v6.12.87-hardened1.patch",
+            "sha256": "0kpsapx0zvg3wryjwfbmynnlpaan2fs62sbs4n28xms178scsa0p",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/v6.12.87-hardened1/linux-hardened-v6.12.87-hardened1.patch"
+        },
+        "sha256": "0c4qidff0qs2x0mvba83cw3ksaz2af3xwabvc839xvsc9djaf4nc",
+        "version": "6.12.87"
+    }
+}
