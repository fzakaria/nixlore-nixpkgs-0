From: "Leopold Johannes Meinel" <leo@meinel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/hardened/patches/6.12: init at v6.12.87-hardened1
Date: Sat, 09 May 2026 21:47:21 +0000
Message-ID: <518508.patch.825a96915ea2@nixpkgs.nixlore.dev>
In-Reply-To: <518508@nixpkgs.nixlore.dev>
References: <518508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518508/commits/825a96915ea22609db212cd8425f511a37c36630
X-GitHub-Login: leomeinel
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
